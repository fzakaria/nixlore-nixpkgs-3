From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/24] ocamlPackages.bytesrw: enable structuredAttrs
Date: Sat, 19 Dec 2026 22:52:22 +0000
Message-ID: <604836.patch.33bcfae73fb8@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/33bcfae73fb883745aabafd39f3213d876ced157
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225222.TTOArZmLtxGrNHYUlTTmklb4Th7a6X4f8BDjdA03m-E@z>

---
 pkgs/development/ocaml-modules/bytesrw/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/bytesrw/default.nix b/pkgs/development/ocaml-modules/bytesrw/default.nix
index a5dacbd885bf..8080ee34f0b2 100644
--- a/pkgs/development/ocaml-modules/bytesrw/default.nix
+++ b/pkgs/development/ocaml-modules/bytesrw/default.nix
@@ -71,6 +71,8 @@ buildTopkgPackage rec {
     ]
   }";
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Composable, memory efficient, byte stream readers and writers compatible with effect-based concurrency";
     longDescription = ''
