From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] hardening: Tiny reindent
Date: Tue, 08 Aug 2017 03:46:02 +0000
Message-ID: <28029.patch.21818ae592a1@nixpkgs.nixlore.dev>
In-Reply-To: <28029@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029/commits/21818ae592a10ec5067cdb396e209099cf7eb020
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/bintools-wrapper/add-hardening.sh | 4 ++--
 pkgs/build-support/cc-wrapper/add-hardening.sh       | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/add-hardening.sh b/pkgs/build-support/bintools-wrapper/add-hardening.sh
index 2ed36df3e1d0..5b3ff9676531 100644
--- a/pkgs/build-support/bintools-wrapper/add-hardening.sh
+++ b/pkgs/build-support/bintools-wrapper/add-hardening.sh
@@ -34,7 +34,7 @@ if (( "${NIX_DEBUG:-0}" >= 1 )); then
   fi
 fi
 
-  for flag in "${!hardeningEnableMap[@]}"; do
+for flag in "${!hardeningEnableMap[@]}"; do
       case $flag in
         pie)
           if [[ ! ("$*" =~ " -shared " || "$*" =~ " -static ") ]]; then
@@ -55,4 +55,4 @@ fi
           # tool supports each flag.
           ;;
       esac
-  done
+done
diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
index 6799899ef89b..e33399f0b625 100644
--- a/pkgs/build-support/cc-wrapper/add-hardening.sh
+++ b/pkgs/build-support/cc-wrapper/add-hardening.sh
@@ -34,7 +34,7 @@ if (( "${NIX_DEBUG:-0}" >= 1 )); then
   fi
 fi
 
-  for flag in "${!hardeningEnableMap[@]}"; do
+for flag in "${!hardeningEnableMap[@]}"; do
       case $flag in
         fortify)
           if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling fortify >&2; fi
@@ -69,4 +69,4 @@ fi
           # tool supports each flag.
           ;;
       esac
-  done
+done
