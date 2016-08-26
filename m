From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv substitute: fail on non-existant input file
Date: Fri, 26 Aug 2016 16:33:27 +0000
Message-ID: <18019.patch.b6c204f088cf@nixpkgs.nixlore.dev>
In-Reply-To: <18019@nixpkgs.nixlore.dev>
References: <18019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18019/commits/b6c204f088cff9cd50d203b6799bd30a98a14179
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #9744
---
 pkgs/stdenv/generic/setup.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 5b50167d9b9f..f704395f147b 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -389,6 +389,11 @@ substitute() {
     local input="$1"
     local output="$2"
 
+    if [ ! -f "$input" ]; then
+      echo "substitute: File \"$input\" does not exist"
+      return 1
+    fi
+
     local -a params=("$@")
 
     local n p pattern replacement varName content
