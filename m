From: "Thibault Gagnaux" <thibault@gagnaux.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Removes vpnc from propagated build inputs
Date: Fri, 18 Oct 2019 09:15:54 +0000
Message-ID: <71318.patch.c12850a74ce2@nixpkgs.nixlore.dev>
In-Reply-To: <71318@nixpkgs.nixlore.dev>
References: <71318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71318/commits/c12850a74ce2e5085f37a2fad4edd0b167581141
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openconnect/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
index c4faf50cbb95..a926ef1e1ddc 100644
--- a/pkgs/tools/networking/openconnect/default.nix
+++ b/pkgs/tools/networking/openconnect/default.nix
@@ -30,7 +30,6 @@ in stdenv.mkDerivation rec {
   buildInputs = [ openssl gnutls gmp libxml2 stoken zlib ]
     ++ stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.PCSC;
   nativeBuildInputs = [ pkgconfig ];
-  propagatedBuildInputs = [ vpnc ];
 
   meta = with stdenv.lib; {
     description = "VPN Client for Cisco's AnyConnect SSL VPN";
