From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] luaPackages.ldbus: Lua 5.1-5.4 -> Lua 5.1-5.5
Date: Mon, 21 Dec 2026 21:35:20 +0000
Message-ID: <605724.patch.b715a3aedce8@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/b715a3aedce869e9bfc90997b02d540e38a78c96
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 054909f64031..b342ce8e81c1 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -1455,7 +1455,7 @@ final: prev: {
       knownRockspec =
         (fetchurl {
           url = "mirror://luarocks/ldbus-scm-0.rockspec";
-          sha256 = "1c0h6fx7avzh89hl17v6simy1p4mjg8bimlsbjybks0zxznd8rbm";
+          sha256 = "1h2w58g9zznw6hs5cal5k5qwabcpzrb5ir3kaxxmmidb3kv65vsg";
         }).outPath;
       src = fetchFromGitHub {
         owner = "daurnimator";
@@ -1464,7 +1464,7 @@ final: prev: {
         hash = "sha256-K7sijzogLsPJUV6n5gmr1aFwEHTScwVWLVEZ6ejy6zo=";
       };
 
-      disabled = luaOlder "5.1" || luaAtLeast "5.5";
+      disabled = luaOlder "5.1" || luaAtLeast "5.6";
 
       meta = {
         homepage = "https://github.com/daurnimator/ldbus";
