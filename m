From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts{,-extra,-cjk}: update
Date: Tue, 11 Feb 2020 19:04:19 +0000
Message-ID: <79762.rc377836929@nixpkgs.nixlore.dev>
In-Reply-To: <79762.rc377827897@nixpkgs.nixlore.dev>
References: <79762@nixpkgs.nixlore.dev> <79762.rc377827897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79762#discussion_r377836929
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

Because the hash is now shared by the `fetchFromGitHub` call in `mkNoto`, rather than using fixed-output derivations for the post-processed packages.

Edit: Ah, I see that using fixed-output derivations here is intentional... I'll investigate that issue in more depth and reconsider.
