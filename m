From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: Use the substitute binary instead of the shell scripted implementation
Date: Wed, 19 Mar 2014 00:03:31 +0000
Message-ID: <1982.patch.de131c176b15@nixpkgs.nixlore.dev>
In-Reply-To: <1982@nixpkgs.nixlore.dev>
References: <1982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1982/commits/de131c176b15f15300f85061c373defc412c39a4
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/common-path.nix  |  1 +
 pkgs/stdenv/generic/setup.sh | 13 +++----------
 2 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/stdenv/common-path.nix b/pkgs/stdenv/common-path.nix
index cff6fd0a3eed..f07b43aa714c 100644
--- a/pkgs/stdenv/common-path.nix
+++ b/pkgs/stdenv/common-path.nix
@@ -11,5 +11,6 @@
   pkgs.gnumake
   pkgs.bash
   pkgs.patch
+  pkgs.substitute
   pkgs.xz
 ]
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 1d79a45678c2..58bba46758f4 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -304,11 +304,7 @@ substitute() {
 
     local -a params=("$@")
 
-    local n p pattern replacement varName content
-
-    # a slightly hacky way to keep newline at the end
-    content="$(cat $input; echo -n X)"
-    content="${content%X}"
+    local n p pattern replacement varName args
 
     for ((n = 2; n < ${#params[*]}; n += 1)); do
         p=${params[$n]}
@@ -332,13 +328,10 @@ substitute() {
             n=$((n + 2))
         fi
 
-        content="${content//"$pattern"/$replacement}"
+        args="$args -r $pattern $replacement"
     done
 
-    # !!! This doesn't work properly if $content is "-n".
-    echo -n "$content" > "$output".tmp
-    if [ -x "$output" ]; then chmod +x "$output".tmp; fi
-    mv -f "$output".tmp "$output"
+    command substitute $args "$input" "$output"
 }
 
 
