From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] need to link against -lgcc_s for the testsuite to work
Date: Fri, 08 Mar 2013 15:47:28 +0000
Message-ID: <363.patch.e863477995d2@nixpkgs.nixlore.dev>
In-Reply-To: <363@nixpkgs.nixlore.dev>
References: <363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363/commits/e863477995d28b77f5fbe7cdd64cc6d87a09c6ff
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/tor/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/tor/default.nix b/pkgs/tools/security/tor/default.nix
index c56f9454fcdb..7b022bc875c0 100644
--- a/pkgs/tools/security/tor/default.nix
+++ b/pkgs/tools/security/tor/default.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libevent openssl zlib ];
 
+  NIX_CFLAGS_LINK = "-lgcc_s";
+
   doCheck = true;
 
   meta = {
