From: "Oleksandr-Zhabenko" <oleksandr.zhabenko@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goose-compiler: enable strict deps and structured attrs
Date: Fri, 11 Dec 2026 20:33:03 +0000
Message-ID: <601016.patch.35d53e4b5830@nixpkgs.nixlore.dev>
In-Reply-To: <601016@nixpkgs.nixlore.dev>
References: <601016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601016/commits/35d53e4b58300e70c8510487833932debd6e5c21
X-GitHub-Login: Oleksandr-Zhabenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211203303.DiO_ENdvRNgNo2De3Rp6EhuRYlyTC2onjsnd5uJS1xw@z>

---
 pkgs/by-name/go/goose-compiler/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/goose-compiler/package.nix b/pkgs/by-name/go/goose-compiler/package.nix
index 45eec1986b17..508e944b2727 100644
--- a/pkgs/by-name/go/goose-compiler/package.nix
+++ b/pkgs/by-name/go/goose-compiler/package.nix
@@ -14,6 +14,8 @@
 stdenv.mkDerivation rec {
   pname = "goose-compiler";
   version = "2026.6";
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "aardappel";
