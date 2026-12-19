From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/31] ocamlPackages.repr: enable structuredAttrs
Date: Sat, 19 Dec 2026 22:52:36 +0000
Message-ID: <604836.patch.5f541d7307bc@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/5f541d7307bc73eb165b970e38030134bdb7458f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225236.hpcVaoyLLxosOMhgyYhsXnmjhApSKEMvT0xRXPfNY6I@z>

---
 pkgs/development/ocaml-modules/repr/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/repr/default.nix b/pkgs/development/ocaml-modules/repr/default.nix
index 737145017ac0..3f4182bb2583 100644
--- a/pkgs/development/ocaml-modules/repr/default.nix
+++ b/pkgs/development/ocaml-modules/repr/default.nix
@@ -38,6 +38,8 @@ buildDunePackage {
     optint
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Dynamic type representations. Provides no stability guarantee";
     homepage = "https://github.com/mirage/repr";
