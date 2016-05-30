From: "endian0A" <matthew.deren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Updated wrapper to add GEM paths
Date: Mon, 30 May 2016 22:12:37 +0000
Message-ID: <15844.patch.43cfdfd9deec@nixpkgs.nixlore.dev>
In-Reply-To: <15844@nixpkgs.nixlore.dev>
References: <15844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15844/commits/43cfdfd9deec0e3cc51a0b87f496156d13bebf5f
X-GitHub-Login: endian0A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/metasploit/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/security/metasploit/default.nix b/pkgs/tools/security/metasploit/default.nix
index 35634e9ad191..720a73a62092 100644
--- a/pkgs/tools/security/metasploit/default.nix
+++ b/pkgs/tools/security/metasploit/default.nix
@@ -21,12 +21,11 @@ stdenv.mkDerivation rec {
 
     bundle install --path=$out/.gem
 
-    # !!! This needs to be tweeked.
-    export GEM_HOME=~/gem/ruby/2.3.0/cache
-    export GEM_PATH=${GEM_PATH}:$out/.gem/ruby/2.3.0
-
     for i in $out/share/msf/msf*; do
-        makeWrapper $i $out/bin/$(basename $i) --prefix RUBYLIB : $out/share/msf/lib
+        makeWrapper $i $out/bin/$(basename $i) \
+	  --prefix RUBYLIB : "$out/share/msf/lib" \
+          --prefix GEM_PATH : "$out/.gem/ruby/2.3.0" \
+          --prefix GEM_PATH : "~/.gem/ruby/2.3.0/cache"
     done
   '';
 
