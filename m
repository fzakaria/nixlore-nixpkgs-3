From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdf-tools: init at v0.70
Date: Mon, 23 Nov 2015 11:24:38 +0000
Message-ID: <11220.c158909056@nixpkgs.nixlore.dev>
In-Reply-To: <11220@nixpkgs.nixlore.dev>
References: <11220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11220#issuecomment-158909056
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lisp` not `list`, also should've read the Makefile (default target does
a lot, too much, actually).

Apply this on top:

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index dc68f61..0c808f4 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -85,16 +85,16 @@ let self = _self // overrides;

   pdf-tools = melpaBuild rec {
     pname = "pdf-tools";
-    version = "v0.70";
-    version = "0.70";
   src = fetchFromGitHub {
     owner = "politza";
     repo = "pdf-tools";
-      rev = "${version}";
-      rev = "v${version}";
     sha256 = "19sy49r3ijh36m7hl4vspw5c4i8pnfqdn4ldm2sqchxigkw56ayl";
   };
   buildInputs = with external; [ autoconf automake libpng zlib poppler pkgconfig ];
-    preBuild = "make";
-    fileSpecs = [ "list/*.el" "server/epdfinfo" ];
-    preBuild = "make server/epdfinfo";
-    fileSpecs = [ "lisp/*.el" "server/epdfinfo" ];
   meta = {
     description = "Emacs support library for PDF files";
     license = gpl3;
