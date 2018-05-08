From: "Joel Burget" <joelburget@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] 1password init at version 0.4
Date: Tue, 08 May 2018 01:36:22 +0000
Message-ID: <40158.patch.0d5ceb59c237@nixpkgs.nixlore.dev>
In-Reply-To: <40158@nixpkgs.nixlore.dev>
References: <40158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40158/commits/0d5ceb59c2377781c6ef705866582c5eeaa7acd4
X-GitHub-Login: joelburget
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              |  5 +++
 pkgs/applications/misc/1password/default.nix | 33 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 3 files changed, 40 insertions(+)
 create mode 100644 pkgs/applications/misc/1password/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 782a3ee6aadd..e31b84b03b0b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1825,6 +1825,11 @@
     github = "joamaki";
     name = "Jussi Maki";
   };
+  joelburget = {
+    email = "joelburget@gmail.com";
+    github = "joelburget";
+    name = "Joel Burget";
+  };
   joelmo = {
     email = "joel.moberg@gmail.com";
     github = "joelmo";
diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
new file mode 100644
index 000000000000..06c556dcdc52
--- /dev/null
+++ b/pkgs/applications/misc/1password/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, lib, fetchzip }:
+
+let
+  src =
+    if stdenv.system == "i686-linux" then fetchzip {
+      url = "https://cache.agilebits.com/dist/1P/op/pkg/v0.4/op_linux_386_v0.4.zip";
+      sha256 = "0mhlqvd3az50gnfil0xlq10855v3bg7yb05j6ndg4h2c551jrq41";
+      stripRoot = false;
+    } else fetchzip {
+      url = "https://cache.agilebits.com/dist/1P/op/pkg/v0.4/op_linux_amd64_v0.4.zip";
+      sha256 = "15cv8xi4slid9jicdmc5xx2r9ag63wcx1mn7hcgzxbxbhyrvwhyf";
+      stripRoot = false;
+    };
+in stdenv.mkDerivation {
+  name = "1password-0.4";
+  inherit src;
+  installPhase = ''
+    mkdir -p $out/bin
+    cp op $out/bin/op.wrapped
+
+    # https://github.com/NixOS/patchelf/issues/66#issuecomment-267743051
+    echo "#!/bin/sh" > $out/bin/op
+    echo $(< $NIX_CC/nix-support/dynamic-linker) $out/bin/op.wrapped \"\$@\" >> $out/bin/op
+    chmod +x $out/bin/op
+  '';
+  meta = with lib; {
+    description = "1Password command-line tool";
+    homepage    = "https://blog.agilebits.com/2017/09/06/announcing-the-1password-command-line-tool-public-beta/";
+    maintainers = with maintainers; [ joelburget ];
+    license     = licenses.unfree;
+    platforms   = [ "i686-linux" "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d0b125b8a23..f3e256d2a519 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -400,6 +400,8 @@ with pkgs;
 
   ### TOOLS
 
+  _1password = callPackage ../applications/misc/1password { };
+
   _9pfs = callPackage ../tools/filesystems/9pfs { };
 
   a2ps = callPackage ../tools/text/a2ps { };
