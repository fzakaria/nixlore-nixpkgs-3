From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts{,-extra,-cjk}: update
Date: Tue, 11 Feb 2020 19:55:41 +0000
Message-ID: <79762.rc377864394@nixpkgs.nixlore.dev>
In-Reply-To: <79762.rc377827897@nixpkgs.nixlore.dev>
References: <79762@nixpkgs.nixlore.dev> <79762.rc377827897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79762#discussion_r377864394
X-GitHub-Login: Mathnerd314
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

From what I remember, the main concern was Hydra running out of disk space, back when it wasn't storing everything in the cloud. I don't have strong feelings either way. It seems recent font packages are free to choose fixed outputs or not.
