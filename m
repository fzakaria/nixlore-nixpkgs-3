From: "Aaron L. Zeng" <me@bcc32.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ocamlPackages.conduit-async: Add async_ssl to propagatedBuildInputs
Date: Mon, 25 May 2020 18:07:24 +0000
Message-ID: <88886.patch.91337f416945@nixpkgs.nixlore.dev>
In-Reply-To: <88886@nixpkgs.nixlore.dev>
References: <88886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88886/commits/91337f4169454333837ab3f87802326d7e362f78
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cohttp/async.nix  | 1 +
 pkgs/development/ocaml-modules/conduit/async.nix | 5 +++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cohttp/async.nix b/pkgs/development/ocaml-modules/cohttp/async.nix
index 23e6f4f10a14..246397b60810 100644
--- a/pkgs/development/ocaml-modules/cohttp/async.nix
+++ b/pkgs/development/ocaml-modules/cohttp/async.nix
@@ -9,6 +9,7 @@ else
 
 	buildDunePackage {
 		pname = "cohttp-async";
+		useDune2 = true;
 		inherit (cohttp) version src;
 
 		buildInputs = [ ppx_sexp_conv ];
diff --git a/pkgs/development/ocaml-modules/conduit/async.nix b/pkgs/development/ocaml-modules/conduit/async.nix
index 1c5834c415a4..f16819ed8aef 100644
--- a/pkgs/development/ocaml-modules/conduit/async.nix
+++ b/pkgs/development/ocaml-modules/conduit/async.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildDunePackage, async, ppx_sexp_conv, conduit }:
+{ stdenv, buildDunePackage, async, async_ssl, ppx_sexp_conv, conduit }:
 
 if !stdenv.lib.versionAtLeast conduit.version "1.0"
 then conduit
@@ -6,11 +6,12 @@ else
 
 buildDunePackage {
 	pname = "conduit-async";
+	useDune2 = true;
 	inherit (conduit) version src;
 
 	buildInputs = [ ppx_sexp_conv ];
 
-	propagatedBuildInputs = [ async conduit ];
+	propagatedBuildInputs = [ async async_ssl conduit ];
 
 	meta = conduit.meta // {
 		description = "A network connection establishment library for Async";
