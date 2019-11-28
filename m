From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xvfb-run: clean up and update package
Date: Thu, 28 Nov 2019 16:00:33 +0000
Message-ID: <74499.rc351855277@nixpkgs.nixlore.dev>
In-Reply-To: <74499.patch.a7a82a0dbf1f@nixpkgs.nixlore.dev>
References: <74499@nixpkgs.nixlore.dev> <74499.patch.a7a82a0dbf1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74499#discussion_r351855277
X-GitHub-Login: davidak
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

It's good to be able to just read the URL there...
