From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/88] mpathconf: init at 0.4.9.83
Date: Sun, 25 Dec 2016 06:10:01 +0000
Message-ID: <21403.patch.e4a5fa0c5373@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/e4a5fa0c53733e8dc9a11069faab9a2a77dd6602
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is basically multipath-tools patched into oblivion so that it's
resulting into a "mpathconf" script.

Although the patches apply to a lot more than just mpathconf and its
manpage, we use filterdiff to only apply all the patches that apply to
either mpathconf or mpathconf.[0-9]* so that we don't need to have the
original source of multipath-tools.

The reason I'm packaging this is that it's needed for libblockdev to
configure multipath devices.

As the description says, it's for editing /etc/multipath.conf so in the
long run let's see whether we actually need this if we can patch
libblockdev so it's not relying on a global multipath.conf at runtime.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/os-specific/linux/mpathconf/default.nix | 42 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/os-specific/linux/mpathconf/default.nix

diff --git a/pkgs/os-specific/linux/mpathconf/default.nix b/pkgs/os-specific/linux/mpathconf/default.nix
new file mode 100644
index 000000000000..b86970f22f78
--- /dev/null
+++ b/pkgs/os-specific/linux/mpathconf/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchgit, patchutils }:
+
+stdenv.mkDerivation rec {
+  name = "mpathconf-${version}";
+  version = "0.4.9.83";
+
+  src = fetchgit {
+    url = "http://pkgs.fedoraproject.org/git/rpms/device-mapper-multipath.git";
+    rev = "906e1e11285fc41097fd89893227664addb00848";
+    sha256 = "153cfsb4y5c4a415bahyspb88xj8bshdmiwk8aik72xni546zvid";
+  };
+
+  specfile = "device-mapper-multipath.spec";
+
+  phases = [ "unpackPhase" "patchPhase" "installPhase" "fixupPhase" ];
+
+  prePatch = ''
+    newPatches="$(sed -n -e 's/^Patch[0-9]\+: *//p' "$specfile")"
+    for patch in $newPatches; do
+      "${patchutils}/bin/filterdiff" \
+        -i '*/multipath/mpathconf' \
+        -i '*/multipath/mpathconf.[0-9]*' \
+        "$patch" > "$patch.tmp"
+      mv "$patch.tmp" "$patch"
+    done
+    patches="$patches $newPatches"
+  '';
+
+  installPhase = ''
+    install -vD multipath/mpathconf "$out/bin/mpathconf"
+    for manpage in multipath/*.[0-9]*; do
+      num="''${manpage##*.}"
+      install -m 644 -vD "$manpage" "$out/share/man/man$num/$manpage"
+    done
+  '';
+
+  meta = {
+    homepage = "http://pkgs.fedoraproject.org/cgit/device-mapper-multipath.git";
+    description = "Simple editing of /etc/multipath.conf";
+    license = stdenv.lib.licenses.gpl2;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a35ef13bb431..ac794115631d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11383,6 +11383,8 @@ in
       inherit modules;
     };
 
+  mpathconf = callPackage ../os-specific/linux/mpathconf { };
+
   multipath-tools = callPackage ../os-specific/linux/multipath-tools { };
 
   musl = callPackage ../os-specific/linux/musl { };
