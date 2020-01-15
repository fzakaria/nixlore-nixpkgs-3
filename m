From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-platform: don't build a development binary
Date: Wed, 15 Jan 2020 22:22:09 +0000
Message-ID: <77726.rc367138704@nixpkgs.nixlore.dev>
In-Reply-To: <77726.rc366733686@nixpkgs.nixlore.dev>
References: <77726@nixpkgs.nixlore.dev> <77726.rc366733686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77726#discussion_r367138704
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/build-bs-platform.nix b/pkgs/development/compilers/bs-platform/build-bs-platform.nix
> @@ -35,11 +35,12 @@ stdenv.mkDerivation {
>    '';
>  
>    buildPhase = ''
> -    node scripts/ninja.js build
> +    # This is an unfortunate name, but it's actually how to build a release
> +    # binary for BuckleScript

I don't think we technically need it, the build script sets is: https://github.com/BuckleScript/bucklescript/blob/0c44d04ea08a4748376de020b2ea76b1ba622981/scripts/install.js#L29
