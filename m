From: "Nikolay Amiantov" <nikoamia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 90/96] stdenv: fail if the patch does not exist
Date: Thu, 09 Oct 2014 10:29:24 +0000
Message-ID: <4433.patch.d15e52f25f36@nixpkgs.nixlore.dev>
In-Reply-To: <4433@nixpkgs.nixlore.dev>
References: <4433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4433/commits/d15e52f25f367d172efe831da89cec7b55123e57
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index ea2ea947b505..e0e9a00a02e9 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -569,6 +569,10 @@ patchPhase() {
 
     for i in $patches; do
         header "applying patch $i" 3
+        if [ ! -r $i ]; then
+            echo "file $i does not exist or not readable"
+            exit 1
+        fi
         local uncompress=cat
         case $i in
             *.gz)
