From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dattobd: init at 0.10.3
Date: Sun, 31 Dec 2017 08:47:37 +0000
Message-ID: <33236.patch.ab88a2124f86@nixpkgs.nixlore.dev>
In-Reply-To: <33236@nixpkgs.nixlore.dev>
References: <33236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33236/commits/ab88a2124f862953bb3c2c392aa0096428cc901c
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/dattobd/default.nix | 28 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/backup/dattobd/default.nix

diff --git a/pkgs/tools/backup/dattobd/default.nix b/pkgs/tools/backup/dattobd/default.nix
new file mode 100644
index 000000000000..922925268326
--- /dev/null
+++ b/pkgs/tools/backup/dattobd/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+
+  name = "${pname}-${version}";
+  pname = "dattobd";
+  version = "0.10.3";
+
+  src = fetchFromGitHub {
+    owner = "datto";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1fw74b7m3qwd5lfg5vx530n9w02ig6gamzq74hw0rxjp43jmkxx3";
+  };
+
+  postPatch = ''
+    patchShebangs src/genconfig.sh
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Kernel module for snapshots and incremental backups of Linux block devices";
+    homepage = https://github.com/datto/dattobd;
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ jluttine ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57c15125d2a3..6de7f2ff93dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1690,6 +1690,8 @@ with pkgs;
 
   darkstat = callPackage ../tools/networking/darkstat { };
 
+  dattobd = callPackage ../tools/backup/dattobd { };
+
   davfs2 = callPackage ../tools/filesystems/davfs2 { };
 
   dbench = callPackage ../development/tools/misc/dbench { };
