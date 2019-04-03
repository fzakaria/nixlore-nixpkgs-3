From: =?utf-8?q?TG_=E2=8A=97_=CE=98?= <*@tg-x.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opam: put the whole /run/current-system/sw as well in OPAM_USER_PATH_RO
Date: Wed, 03 Apr 2019 23:53:17 +0000
Message-ID: <58951.patch.474574316c1f@nixpkgs.nixlore.dev>
In-Reply-To: <58951@nixpkgs.nixlore.dev>
References: <58951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58951/commits/474574316c1f49f3047055acdfdb71913442619e
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/opam/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ocaml/opam/default.nix b/pkgs/development/tools/ocaml/opam/default.nix
index a7f06e734530..29c5f94d32a3 100644
--- a/pkgs/development/tools/ocaml/opam/default.nix
+++ b/pkgs/development/tools/ocaml/opam/default.nix
@@ -104,7 +104,7 @@ in stdenv.mkDerivation rec {
     makeWrapper $out/bin/.opam-wrapped $out/bin/opam \
       --argv0 "opam" \
       --suffix PATH : ${aspcud}/bin:${unzip}/bin:${curl}/bin:${lib.optionalString stdenv.isLinux "${bubblewrap}/bin:"}${getconf}/bin \
-      --set OPAM_USER_PATH_RO /run/current-system/sw/bin:/nix/
+      --set OPAM_USER_PATH_RO /run/current-system/sw:/nix
     $out/bin/opam-installer --prefix=$installer opam-installer.install
   '';
 
