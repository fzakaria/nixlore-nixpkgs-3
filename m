From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/22] python3Packages.pywidevine: fix patch and relax pycryptodome
Date: Wed, 30 Sep 2026 16:36:42 +0000
Message-ID: <568727.patch.9679a55c28cd@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/9679a55c28cd62766ba79ac08e77654b6a714b2c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../construct-2.10-compatibility.patch        | 101 ++++++++++++++++++
 .../python-modules/pywidevine/default.nix     |   2 +
 2 files changed, 103 insertions(+)

diff --git a/pkgs/development/python-modules/pywidevine/construct-2.10-compatibility.patch b/pkgs/development/python-modules/pywidevine/construct-2.10-compatibility.patch
index dc83e11ae27c..b498fe396ab2 100644
--- a/pkgs/development/python-modules/pywidevine/construct-2.10-compatibility.patch
+++ b/pkgs/development/python-modules/pywidevine/construct-2.10-compatibility.patch
@@ -18,3 +18,104 @@
          "type_" / CEnum(
              Int8ub,
              **{t.name: t.value for t in DeviceTypes}
+--- a/pywidevine/pssh.py
++++ b/pywidevine/pssh.py
+@@ -88,21 +88,25 @@
+                     if data_serialized != data:  # not actually a WidevinePsshData
+                         raise DecodeError()
+                     box = Box.parse(Box.build(dict(
+-                        type=b"pssh",
+-                        version=0,
+-                        flags=0,
+-                        system_ID=PSSH.SystemId.Widevine,
+-                        init_data=data_serialized
++                        type="pssh",
++                        data=dict(
++                            version=0,
++                            flags=0,
++                            system_ID=PSSH.SystemId.Widevine,
++                            init_data=data_serialized
++                        )
+                     )))
+                 except DecodeError:  # not a widevine cenc header
+                     if "</WRMHEADER>".encode("utf-16-le") in data:
+                         # TODO: Actually parse `data` as a PlayReadyHeader object and store that instead
+                         box = Box.parse(Box.build(dict(
+-                            type=b"pssh",
+-                            version=0,
+-                            flags=0,
+-                            system_ID=PSSH.SystemId.PlayReady,
+-                            init_data=data
++                            type="pssh",
++                            data=dict(
++                                version=0,
++                                flags=0,
++                                system_ID=PSSH.SystemId.PlayReady,
++                                init_data=data
++                            )
+                         )))
+                     elif strict:
+                         raise DecodeError(f"Could not parse data as a {Container} nor a {WidevinePsshData}.")
+@@ -111,13 +115,17 @@
+                         # The license server likely has something custom to parse it.
+                         # See doc-string about Lenient mode for more information.
+                         box = Box.parse(Box.build(dict(
+-                            type=b"pssh",
+-                            version=0,
+-                            flags=0,
+-                            system_ID=PSSH.SystemId.Widevine,
+-                            init_data=data
++                            type="pssh",
++                            data=dict(
++                                version=0,
++                                flags=0,
++                                system_ID=PSSH.SystemId.Widevine,
++                                init_data=data
++                            )
+                         )))
+ 
++        # pymp4 exposes parsed box payload fields under ``data``.
++        box = box.data if hasattr(box, "data") else box
+         self.version = box.version
+         self.flags = box.flags
+         self.system_id = box.system_ID
+@@ -184,12 +192,14 @@
+                 )
+ 
+         pssh = cls(Box.parse(Box.build(dict(
+-            type=b"pssh",
+-            version=version,
+-            flags=flags,
+-            system_ID=system_id,
+-            init_data=[init_data, b""][init_data is None]
+-            # key_IDs should not be set yet
++            type="pssh",
++            data=dict(
++                version=version,
++                flags=flags,
++                system_ID=system_id,
++                init_data=[init_data, b""][init_data is None]
++                # key_IDs should not be set yet
++            )
+         ))))
+ 
+         if key_ids:
+@@ -284,12 +294,14 @@
+     def dump(self) -> bytes:
+         """Export the PSSH object as a full PSSH box in bytes form."""
+         return Box.build(dict(
+-            type=b"pssh",
+-            version=self.version,
+-            flags=self.flags,
+-            system_ID=self.system_id,
+-            key_IDs=self.key_ids if self.version == 1 and self.key_ids else None,
+-            init_data=self.init_data
++            type="pssh",
++            data=dict(
++                version=self.version,
++                flags=self.flags,
++                system_ID=self.system_id,
++                key_IDs=self.key_ids if self.version == 1 and self.key_ids else None,
++                init_data=self.init_data
++            )
+         ))
diff --git a/pkgs/development/python-modules/pywidevine/default.nix b/pkgs/development/python-modules/pywidevine/default.nix
index 1b8b459608fe..836e19547d6f 100644
--- a/pkgs/development/python-modules/pywidevine/default.nix
+++ b/pkgs/development/python-modules/pywidevine/default.nix
@@ -26,6 +26,8 @@ buildPythonPackage (finalAttrs: {
     ./construct-2.10-compatibility.patch
   ];
 
+  pythonRelaxDeps = [ "pycryptodome" ];
+
   build-system = [ poetry-core ];
 
   dependencies = [
