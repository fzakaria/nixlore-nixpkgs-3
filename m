From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts{,-extra,-cjk}: update
Date: Tue, 11 Feb 2020 19:10:39 +0000
Message-ID: <79762.rc377840306@nixpkgs.nixlore.dev>
In-Reply-To: <79762.rc377827897@nixpkgs.nixlore.dev>
References: <79762@nixpkgs.nixlore.dev> <79762.rc377827897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79762#discussion_r377840306
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -39,37 +54,39 @@ let
> [...]
>  in
>  
>  {
>    noto-fonts = mkNoto {
> -    name = "noto-fonts";
> +    pname = "noto-fonts";
>      weights = "{Regular,Bold,Light,Italic,BoldItalic,LightItalic}";
> -    sha256 = "0kvq5ldip2ra2njlxg9fxj46nfqzq5l3n359d3kwfbsld7hixm2d";

My personal feeling is that fixed-output derivations are error-prone and inelegant, and avoiding rebuilding some font packages when e.g. bash updates and everything needs rebuilding anyway isn't worth the deviation from the style of normal package builds.

However, it's true that rebuilding when the C compiler changes is unnecessary. A half-way solution would be to move over to using `stdenvNoCC`/`runCommandNoCC`; what do you think of that?
