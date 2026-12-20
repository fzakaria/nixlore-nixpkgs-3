From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbsd: fix man page installation paths
Date: Sun, 20 Dec 2026 16:31:40 +0000
Message-ID: <605115.patch.d68fa38066dd@nixpkgs.nixlore.dev>
In-Reply-To: <605115@nixpkgs.nixlore.dev>
References: <605115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605115/commits/d68fa38066dd1b1fa34ebb043837f82d5a750860
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/os-specific/bsd/openbsd/pkgs/libc.nix                     | 3 ---
 .../bsd/openbsd/pkgs/openbsdSetupHook/setup-hook.sh            | 2 +-
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libc.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libc.nix
index 77a86619f0ba..f4817d246392 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/libc.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libc.nix
@@ -45,9 +45,6 @@ symlinkJoin {
 
   postBuild = ''
     rm -r "$out/nix-support"
-    mkdir -p "$man/share/man"
-    mv "$out/share"/man* "$man/share/man"
-    rmdir "$out/share"
     fixupPhase
   '';
 
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/openbsdSetupHook/setup-hook.sh b/pkgs/os-specific/bsd/openbsd/pkgs/openbsdSetupHook/setup-hook.sh
index dbd016fcb59c..64922a2049df 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/openbsdSetupHook/setup-hook.sh
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/openbsdSetupHook/setup-hook.sh
@@ -1,6 +1,6 @@
 addOpenBSDMakeFlags() {
   prependToVar makeFlags "INCSDIR=${!outputDev}/include"
-  prependToVar makeFlags "MANDIR=${!outputMan}/share/man"
+  prependToVar makeFlags "MANDIR=${!outputMan}/share/man/man"
   # Variables are used to declare dependencies, but we handle them with cc-wrapper
   prependToVar makeFlags "CRTBEGIN="
   prependToVar makeFlags "CRTEND="
