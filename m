From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python3Packages.pure-pcapy3: drop
Date: Fri, 25 Dec 2026 01:11:22 +0000
Message-ID: <607097.patch.5f09ca6d7366@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/5f09ca6d7366ed4ee715dde3074fb7458ae249e2
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pure-pcapy3/default.nix    | 31 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pure-pcapy3/default.nix

diff --git a/pkgs/development/python-modules/pure-pcapy3/default.nix b/pkgs/development/python-modules/pure-pcapy3/default.nix
deleted file mode 100644
index 8e1d9b5c8dc3..000000000000
--- a/pkgs/development/python-modules/pure-pcapy3/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-}:
-
-buildPythonPackage rec {
-  pname = "pure-pcapy3";
-  version = "1.0.1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-uZ5F8W1K1BDrXrvH1dOeNT1+2n6G8K1S5NxcRaez6pI=";
-  };
-
-  # fixes: AttributeError: 'FixupTest' object has no attribute 'assertEquals'. Did you mean: 'assertEqual'?
-  postPatch = ''
-    substituteInPlace test/__init__.py \
-      --replace-fail "assertEquals" "assertEqual"
-  '';
-
-  pythonImportsCheck = [ "pure_pcapy" ];
-
-  meta = {
-    description = "Reimplementation of pcapy";
-    homepage = "https://github.com/rcloran/pure-pcapy-3";
-    license = lib.licenses.bsd2;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 58d9148f109c..442be2aba1ce 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -627,6 +627,7 @@ mapAliases {
   ptable = throw "ptable has been removed, as it is unmaintained and broken"; # added 2025-05-25
   publicsuffix = throw "'publicsuffix' is unmaintained since 2019. The API compatible publicsuffix2 should be used instead."; # Added 2025-12-19
   pubnubsub-handler = throw "'pubnubsub-handler' was removed because Home Assistant no longer uses it"; # added 2026-12-24
+  pure-pcapy3 = throw "'pure-pcapy3' was removed because 'bellows' no longer depends on it"; # added 2026-12-24
   push-receiver = throw "push-receiver has been removed since it is unmaintained for 3 years"; # added 2025-05-17
   pushbullet = throw "'pushbullet' has been renamed to/replaced by 'pushbullet-py'"; # Converted to throw 2025-10-29
   Pweave = throw "'Pweave' has been renamed to/replaced by 'pweave'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4931b035b7fe..87ab0a89d6f8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14521,8 +14521,6 @@ self: super: with self; {
 
   pure-magic-rs = callPackage ../development/python-modules/pure-magic-rs { };
 
-  pure-pcapy3 = callPackage ../development/python-modules/pure-pcapy3 { };
-
   pure-protobuf = callPackage ../development/python-modules/pure-protobuf { };
 
   pure-python-adb = callPackage ../development/python-modules/pure-python-adb { };
