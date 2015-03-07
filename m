From: "Simon Jagoe" <simon@simonjagoe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix calling patchelf against a non-existent path
Date: Sat, 07 Mar 2015 21:40:41 +0000
Message-ID: <6701.patch.194c6e680759@nixpkgs.nixlore.dev>
In-Reply-To: <6701@nixpkgs.nixlore.dev>
References: <6701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6701/commits/194c6e680759ed577136a9a77543bb7c9a46a6df
X-GitHub-Login: sjagoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/vagrant/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
index d5a2cfe1e9cc..fbb07f051bc5 100644
--- a/pkgs/development/tools/vagrant/default.nix
+++ b/pkgs/development/tools/vagrant/default.nix
@@ -89,7 +89,7 @@ stdenv.mkDerivation rec {
     # rewrite RPATH of embedded libraries to reference the embedded lib
     # directory
     patchelf --set-rpath "\$ORIGIN/../lib:\$ORIGIN/../../../../../lib" \
-        "$out/opt/vagrant/embedded/gems/gems/nokogiri-1.6.3.1/lib/nokogiri/nokogiri.so"
+        "opt/vagrant/embedded/gems/gems/nokogiri-1.6.3.1/lib/nokogiri/nokogiri.so"
 
     mkdir -p "$out"
     cp -r opt "$out"
