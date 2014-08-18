From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] gcc-wrapper.sh: Unify params with ld-wrapper.sh.
Date: Mon, 18 Aug 2014 09:48:31 +0000
Message-ID: <3654.patch.7e87a48b9dde@nixpkgs.nixlore.dev>
In-Reply-To: <3654@nixpkgs.nixlore.dev>
References: <3654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3654/commits/7e87a48b9ddeb8710fadc3835f385681ed4f4b09
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed in preparation of adding support for @file command line arguments
in a consistent manner.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/build-support/gcc-wrapper/gcc-wrapper.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh b/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
index c53fd44207d0..8190e5a11252 100644
--- a/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
+++ b/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
@@ -17,7 +17,8 @@ dontLink=0
 getVersion=0
 nonFlagArgs=0
 
-for i in "$@"; do
+params=("$@")
+for i in "${params[@]}"; do
     if test "$i" = "-c"; then
         dontLink=1
     elif test "$i" = "-S"; then
@@ -54,7 +55,6 @@ fi
 
 
 # Optionally filter out paths not refering to the store.
-params=("$@")
 if test "$NIX_ENFORCE_PURITY" = "1" -a -n "$NIX_STORE"; then
     rest=()
     n=0
