From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rippled: update to 0.27.3-sp2
Date: Wed, 18 Mar 2015 19:31:20 +0000
Message-ID: <6881.patch.12fde06cdd7b@nixpkgs.nixlore.dev>
In-Reply-To: <6881@nixpkgs.nixlore.dev>
References: <6881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6881/commits/12fde06cdd7bea759ec296fa78c0eaa6c11ed92d
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/rippled/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/rippled/default.nix b/pkgs/servers/rippled/default.nix
index ca0a331e3212..39a7460674eb 100644
--- a/pkgs/servers/rippled/default.nix
+++ b/pkgs/servers/rippled/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "rippled-${version}";
-  version = "0.26.0";
+  version = "0.27.3-sp2";
 
   src = fetchFromGitHub {
     owner = "ripple";
     repo = "rippled";
-    rev = "0.26.2";
-    sha256 = "06hcc3nnzp9f6j00890f41rrn4djwlcwkzmqnw4yra74sswgji5y";
+    rev = version;
+    sha256 = "1q4i87cc7yks9slpgrfnlimngm45n3h035ssjvywmfwhhh7r9m3y";
   };
 
   postPatch = ''
@@ -20,15 +20,15 @@ stdenv.mkDerivation rec {
   buildPhase = "scons build/rippled";
 
   installPhase = ''
-    mkdir -p $out/bin    
+    mkdir -p $out/bin
     cp build/rippled $out/bin/
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Ripple P2P payment network reference server";
     homepage = https://ripple.com;
-    maintainers = [ stdenv.lib.maintainers.emery ];
-    license = stdenv.lib.licenses.isc;
-    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ maintainers.emery maintainers.offline ];
+    license = licenses.isc;
+    platforms = platforms.linux;
   };
 }
