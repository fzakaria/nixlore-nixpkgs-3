From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xvfb-run: clean up and update package
Date: Thu, 28 Nov 2019 16:25:37 +0000
Message-ID: <74499.rc351866724@nixpkgs.nixlore.dev>
In-Reply-To: <74499.rc351855277@nixpkgs.nixlore.dev>
References: <74499@nixpkgs.nixlore.dev> <74499.rc351855277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74499#discussion_r351866724
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xvfb-run/default.nix b/pkgs/tools/misc/xvfb-run/default.nix
> @@ -29,9 +29,9 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with stdenv.lib; {
> -    description = ''Starter script for an instance of Xvfb, the "fake" X server'';
> -    inherit (src.meta) homepage;
> -    license = licenses.gpl2;
> +    description = "A wrapper for the Xvfb command which simplifies the task of running commands";
> +    homepage = src.meta.homepage +  "debian/local";

Yeah. Personally, I am not a fan of `src.meta.homepage` either. I frequently click on `meta.homepage` URL when reviewing PRs and this prevents this use case without evaluation the expression.
