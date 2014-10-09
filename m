From: "Nikolay Amiantov" <nikoamia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: fail if the patch does not exist
Date: Thu, 09 Oct 2014 19:26:36 +0000
Message-ID: <4445.patch.6ab41ec7ef2a@nixpkgs.nixlore.dev>
In-Reply-To: <4445@nixpkgs.nixlore.dev>
References: <4445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4445/commits/6ab41ec7ef2ae53264a909acf2c92b3317d0a878
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index ea2ea947b505..8dbf0b4e6c13 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -569,6 +569,10 @@ patchPhase() {
 
     for i in $patches; do
         header "applying patch $i" 3
+        if [ ! -r $i ]; then
+          echo "file $i does not exist or not readable"
+          exit 1
+        fi
         local uncompress=cat
         case $i in
             *.gz)
