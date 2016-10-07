From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] socat2pre: enable ip6 on darwin
Date: Fri, 07 Oct 2016 08:54:26 +0000
Message-ID: <19319.patch.e0a780126ff3@nixpkgs.nixlore.dev>
In-Reply-To: <19319@nixpkgs.nixlore.dev>
References: <19319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19319/commits/e0a780126ff3b3e2842c565e9ad84ffaeae05768
X-GitHub-Login: hschaeidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/socat/2.x.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/networking/socat/2.x.nix b/pkgs/tools/networking/socat/2.x.nix
index 1f25e002159f..11af161893fb 100644
--- a/pkgs/tools/networking/socat/2.x.nix
+++ b/pkgs/tools/networking/socat/2.x.nix
@@ -10,8 +10,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ openssl ];
 
-  configureFlags = stdenv.lib.optionalString stdenv.isDarwin "--disable-ip6";
-
   patches = stdenv.lib.singleton ./libressl-fixes.patch ;
 
   meta = with stdenv.lib; {
