From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/71] ocamlPackages.vg: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:05:09 +0000
Message-ID: <605990.patch.75323052abf1@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/75323052abf1c20a44cb22326cd7305d429d5cd5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140509.MXdwHWCToPrsi50j3v3cQptkkeGaDDIoKXhlEVpOx98@z>

---
 pkgs/development/ocaml-modules/vg/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/vg/default.nix b/pkgs/development/ocaml-modules/vg/default.nix
index 508e4055200f..baf9ab8ce63e 100644
--- a/pkgs/development/ocaml-modules/vg/default.nix
+++ b/pkgs/development/ocaml-modules/vg/default.nix
@@ -57,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   inherit (topkg) installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Declarative 2D vector graphics for OCaml";
     longDescription = ''
