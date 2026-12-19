From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/24] ocamlPackages.ocsigen_server: enable structuredAttrs
Date: Sat, 19 Dec 2026 22:52:35 +0000
Message-ID: <604836.patch.ebb8b93bedef@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/ebb8b93bedef911a8bb2c1b608621b599ecbd1ca
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225235.zsTfN3sQcgcZenM8kGtgQBDr4gM_GniSTfVNdp2gHz4@z>

---
 pkgs/development/ocaml-modules/ocsigen-server/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/ocsigen-server/default.nix b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
index 02ef32c643cf..7ab131788b28 100644
--- a/pkgs/development/ocaml-modules/ocsigen-server/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
@@ -101,6 +101,8 @@ buildDunePackage (finalAttrs: {
 
   dontPatchShebangs = true;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "http://ocsigen.org/ocsigenserver/";
     description = "Full featured Web server";
