From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: Use "pipefail" in setup.sh
Date: Fri, 10 Oct 2014 09:50:53 +0000
Message-ID: <4453.patch.66d89ef2a4ff@nixpkgs.nixlore.dev>
In-Reply-To: <4453@nixpkgs.nixlore.dev>
References: <4453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4453/commits/66d89ef2a4ff8b9a525985de3ae197dface0d8a5
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 03859f3ba8af..24deac21c59f 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1,4 +1,5 @@
 set -e
+set -o pipefail
 
 : ${outputs:=out}
 
@@ -568,10 +569,6 @@ patchPhase() {
 
     for i in $patches; do
         header "applying patch $i" 3
-        if [ ! -r "$i" ]; then
-            echo "file $i does not exist or not readable"
-            exit 1
-        fi
         local uncompress=cat
         case "$i" in
             *.gz)
