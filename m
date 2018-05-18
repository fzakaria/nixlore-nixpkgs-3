From: "Adminius" <admin@ipc.0.njk.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] coreutils: fix tests failing on f2fs
Date: Fri, 18 May 2018 12:46:31 +0000
Message-ID: <40719.patch.8eff1be854e2@nixpkgs.nixlore.dev>
In-Reply-To: <40719@nixpkgs.nixlore.dev>
References: <40719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40719/commits/8eff1be854e23898818bc5a892aa2b503ebbb272
X-GitHub-Login: voobscout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/coreutils/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index 589c58d0acc0..056523138cae 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -23,11 +23,12 @@ stdenv.mkDerivation rec {
 
   patches = optional hostPlatform.isCygwin ./coreutils-8.23-4.cygwin.patch;
 
-  # The test tends to fail on btrfs and maybe other unusual filesystems.
+  # The test tends to fail on btrfs, f2fs and maybe other unusual filesystems.
   postPatch = optionalString (!hostPlatform.isDarwin) ''
     sed '2i echo Skipping dd sparse test && exit 0' -i ./tests/dd/sparse.sh
     sed '2i echo Skipping cp sparse test && exit 0' -i ./tests/cp/sparse.sh
     sed '2i echo Skipping rm deep-2 test && exit 0' -i ./tests/rm/deep-2.sh
+    sed '2i echo Skipping du threshold test && exit 0' -i ./tests/du/threshold.sh
     sed '2i echo Skipping du long-from-unreadable test && exit 0' -i ./tests/du/long-from-unreadable.sh
     sed '2i echo Skipping chmod setgid test && exit 0' -i ./tests/chmod/setgid.sh
     substituteInPlace ./tests/install/install-C.sh \
