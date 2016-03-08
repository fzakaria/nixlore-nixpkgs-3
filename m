From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texFunctions.runLatex {} fails to invoke pdflatex
Date: Tue, 08 Mar 2016 10:19:04 +0000
Message-ID: <13732.c193706075@nixpkgs.nixlore.dev>
In-Reply-To: <13732@nixpkgs.nixlore.dev>
References: <13732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13732#issuecomment-193706075
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It partially works, but now it cannot find beamer.cls :-)

I'm now trying to figure out how I can include the texLive package that
provides it, but it seems that the runLatex{} function has no interface yet
allowing you to include stuff from the giant texLive distribution?

On Tue, Mar 8, 2016 at 9:50 AM, Vladimír Čunát notifications@github.com
wrote:

> Ah, yes, it isn't very user-friendly ATM. I would commit this:
> 
> diff --git a/pkgs/tools/typesetting/tex/nix/default.nix b/pkgs/tools/typesetting/tex/nix/default.nix
> index 5cd5515..ce5c025 100644--- a/pkgs/tools/typesetting/tex/nix/default.nix+++ b/pkgs/tools/typesetting/tex/nix/default.nix@@ -17,7 +17,9 @@ rec {
>      assert generatePDF -> !generatePS;
> 
> ```
>  let-      tex = pkgs.texlive.combine texPackages;+      tex = pkgs.texlive.combine+        # always include basic stuff you need for LaTeX+        ({inherit (pkgs.texlive) scheme-basic;} // texPackages);
>  in
> 
>  pkgs.stdenv.mkDerivation {
> ```
> 
> Will it fully cover the usual use cases?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/13732#issuecomment-193692557.
