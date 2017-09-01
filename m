From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] duplicity-back-sh: init at v1.3.0
Date: Fri, 01 Sep 2017 14:34:17 +0000
Message-ID: <28850.patch.3bc26848bcbf@nixpkgs.nixlore.dev>
In-Reply-To: <28850@nixpkgs.nixlore.dev>
References: <28850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28850/commits/3bc26848bcbf6736089566936987bf9e65e7eb8a
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../backup/duplicity-backup-sh/default.nix    | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/tools/backup/duplicity-backup-sh/default.nix

diff --git a/pkgs/tools/backup/duplicity-backup-sh/default.nix b/pkgs/tools/backup/duplicity-backup-sh/default.nix
new file mode 100644
index 000000000000..88aa76c77c88
--- /dev/null
+++ b/pkgs/tools/backup/duplicity-backup-sh/default.nix
@@ -0,0 +1,46 @@
+{ stdenv, fetchFromGitHub, makeWrapper
+, bash, coreutils, gawk, gnugrep, which
+, duplicity, gnupg
+}:
+
+stdenv.mkDerivation rec {
+  name = "duplicity-backup-sh-${version}";
+  version = "v1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "zertrin";
+    repo = "duplicity-backup.sh";
+    rev = "${version}";
+    sha256 = "0wswm91j2k457p067x07qgdwsjlxm5vqbs8nlg1hy4z02ihqriq6";
+  };
+
+  buildInputs = [ makeWrapper ];
+
+  phases = [ "unpackPhase" "installPhase" ];
+
+  installPhase = ''
+    mkdir -p "$out/bin"
+    mkdir -p "$out/share/duplicity-backup.sh"
+    sed -i 's|/usr/bin/env bash|${bash}/bin/bash|' duplicity-backup.sh
+    mv duplicity-backup.sh "$out/bin"
+    wrapProgram "$out/bin/duplicity-backup.sh" \
+      --prefix PATH : "${stdenv.lib.makeBinPath [
+        bash coreutils gawk gnugrep which
+        duplicity gnupg
+      ]}"
+    mv duplicity-backup.conf.example "$out/share/duplicity-backup.sh/"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Bash wrapper script for automated backups with duplicity";
+    longDescription = ''
+      duplicity-backup.sh is a wrapper script derived from the
+      dt-s3-backup.sh script of Damon Timm and designed to automate and
+      simplify the remote backup process of duplicity on Amazon S3
+      instances or other backup destinations.
+    '';
+    homepage = https://zertrin.org/projects/duplicity-backup/;
+    license = licenses.gpl3;
+    platforms = stdenv.lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 890d69d4f0b6..44e8647769ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1749,6 +1749,8 @@ with pkgs;
     gnupg = gnupg1;
   };
 
+  duplicity-backup-sh = callPackage ../tools/backup/duplicity-backup-sh { };
+
   duply = callPackage ../tools/backup/duply { };
 
   dvdisaster = callPackage ../tools/cd-dvd/dvdisaster { };
