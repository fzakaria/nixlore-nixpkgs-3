From: "Julien Langlois" <yourstruly@julienlanglois.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Code review: remove bin output.
Date: Mon, 23 Apr 2018 07:56:00 +0000
Message-ID: <39358.patch.b41f0a41b927@nixpkgs.nixlore.dev>
In-Reply-To: <39358@nixpkgs.nixlore.dev>
References: <39358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39358/commits/b41f0a41b927415ae1ccdbdf64bffcf68041b5dc
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/hitch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/hitch/default.nix b/pkgs/servers/hitch/default.nix
index 90cfdd842492..366934829b86 100644
--- a/pkgs/servers/hitch/default.nix
+++ b/pkgs/servers/hitch/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ docutils libev openssl ];
 
-  outputs = [ "bin" "out" "doc" "man" ];
+  outputs = [ "out" "doc" "man" ];
 
   meta = with stdenv.lib; {
     description = "Hitch is a libev-based high performance SSL/TLS proxy by Varnish Software";
