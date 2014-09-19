From: "Nikolay Amiantov" <nikoamia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: fail if the patch does not exist
Date: Fri, 19 Sep 2014 22:39:32 +0000
Message-ID: <4175.patch.9709ef49db86@nixpkgs.nixlore.dev>
In-Reply-To: <4175@nixpkgs.nixlore.dev>
References: <4175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4175/commits/9709ef49db86dcfdd6e8ccec89e6d760294528d2
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index c3b9033b49a6..78f810795906 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -548,6 +548,10 @@ patchPhase() {
 
     for i in $patches; do
         header "applying patch $i" 3
+        if [ ! -r $i ]; then
+          echo "file $i does not exist or not readable"
+          exit 1
+        fi
         local uncompress=cat
         case $i in
             *.gz)
