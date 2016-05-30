From: "endian0A" <matthew.deren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Added static tar.gz for download and install - prevent hash clash
Date: Mon, 30 May 2016 22:12:36 +0000
Message-ID: <15844.patch.4dcd7a40e597@nixpkgs.nixlore.dev>
In-Reply-To: <15844@nixpkgs.nixlore.dev>
References: <15844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15844/commits/4dcd7a40e5974bd36906542744f20221af945baa
X-GitHub-Login: endian0A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/metasploit/configs/msfpaths.txt      |  4 +++-
 pkgs/tools/security/metasploit/default.nix        | 15 +++++++--------
 2 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/security/metasploit/configs/msfpaths.txt b/pkgs/tools/security/metasploit/configs/msfpaths.txt
index 683df596a7c1..4dfb1e2abbe2 100644
--- a/pkgs/tools/security/metasploit/configs/msfpaths.txt
+++ b/pkgs/tools/security/metasploit/configs/msfpaths.txt
@@ -1 +1,3 @@
-export GEM_PATH=/nix/store/zckis32mx991gsk25xsrnig8c9r87rkk-metasploit-framework-4.12.5/.gem/ruby/2.3.0:/nix/store/rn1qcfnc65n519x02cf3ck0mpr92cv5i-user-environment/lib/ruby/gems/2.3.1
+GEM_HOME=/home/matt/.gem/ruby/2.3.0/cache/
+GEM_PATH=/nix/store/7j49lcxbbcyn5lf2w9da8xm0kgn0b2ss-metasploit-framework-4.12.5/.gem/ruby/2.3.0
+
diff --git a/pkgs/tools/security/metasploit/default.nix b/pkgs/tools/security/metasploit/default.nix
index 717bc4598ec1..35634e9ad191 100644
--- a/pkgs/tools/security/metasploit/default.nix
+++ b/pkgs/tools/security/metasploit/default.nix
@@ -1,13 +1,13 @@
-{ stdenv, fetchgit, makeWrapper, ruby, bundler, bundlerEnv, git, postgresql, libpcap, sqlite, zlib }:
+{ stdenv, fetchurl, makeWrapper, ruby, bundler, bundlerEnv, git, postgresql, libpcap, sqlite, zlib }:
 
 stdenv.mkDerivation rec {
   name = "metasploit-framework-${version}";
   version = "4.12.5";
 
 
-  src = fetchgit {
-    url = "https://github.com/rapid7/metasploit-framework.git";
-    sha256 = "0rzn2lax3nvhgmfivr7jdifir9j8f1f7mk2ypksr8lvqk4hr54kw";
+  src = fetchurl {
+    url = "https://github.com/rapid7/metasploit-framework/archive/4.12.5.tar.gz";
+    sha256 = "0xwkshxprpjssda6lwys0f12dp0q3sgxvdzwciyhsgxkcf672cwv";
   };
 
 
@@ -21,10 +21,9 @@ stdenv.mkDerivation rec {
 
     bundle install --path=$out/.gem
 
-
-    # !!! Must manually set bundler gem path !!!! 
-    export GEM_HOME=$out/.gem
-    export HOME=$out/.gem/bin:$PATH
+    # !!! This needs to be tweeked.
+    export GEM_HOME=~/gem/ruby/2.3.0/cache
+    export GEM_PATH=${GEM_PATH}:$out/.gem/ruby/2.3.0
 
     for i in $out/share/msf/msf*; do
         makeWrapper $i $out/bin/$(basename $i) --prefix RUBYLIB : $out/share/msf/lib
