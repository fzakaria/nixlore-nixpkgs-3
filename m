From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/71] ocamlPackages.uuseg: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:04:55 +0000
Message-ID: <605990.patch.215aa2fb76ba@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/215aa2fb76bacc5f5151b3d8088705049b7f9a30
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140455.1V9PbS0XyarvLgzlaiZOAjGZKF3jaLQkwsPV-Oi9ys4@z>

---
 pkgs/development/ocaml-modules/uuseg/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/uuseg/default.nix b/pkgs/development/ocaml-modules/uuseg/default.nix
index 2fef40d8fc15..de3c54246e8a 100644
--- a/pkgs/development/ocaml-modules/uuseg/default.nix
+++ b/pkgs/development/ocaml-modules/uuseg/default.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   inherit (topkg) installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "OCaml library for segmenting Unicode text";
     homepage = "https://erratique.ch/software/uuseg";
