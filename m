From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.charon: disable for OCaml < 5.3
Date: Mon, 14 Dec 2026 20:31:23 +0000
Message-ID: <602474.patch.d543f73deaa3@nixpkgs.nixlore.dev>
In-Reply-To: <602474@nixpkgs.nixlore.dev>
References: <602474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602474/commits/d543f73deaa31641276ed1ff358e65901023abfd
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/charon/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/charon/default.nix b/pkgs/development/ocaml-modules/charon/default.nix
index 74117a06da43..280fa3be7395 100644
--- a/pkgs/development/ocaml-modules/charon/default.nix
+++ b/pkgs/development/ocaml-modules/charon/default.nix
@@ -22,6 +22,8 @@ buildDunePackage (finalAttrs: {
   version = "2026.12.06";
   __structuredAttrs = true;
 
+  minimalOCamlVersion = "5.3";
+
   src = fetchFromGitHub {
     owner = "AeneasVerif";
     repo = "charon";
