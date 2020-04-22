From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use Open Watcom to build VirtualBox BIOS
Date: Wed, 22 Apr 2020 23:04:26 +0000
Message-ID: <85772.rc413391342@nixpkgs.nixlore.dev>
In-Reply-To: <85772.patch.c26e7f9aac4a@nixpkgs.nixlore.dev>
References: <85772@nixpkgs.nixlore.dev> <85772.patch.c26e7f9aac4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85772#discussion_r413391342
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/open-watcom-bin/default.nix b/pkgs/development/compilers/open-watcom-bin/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +in
> +stdenvNoCC.mkDerivation rec {
> +  pname = "open-watcom-bin";
> +  inherit version;
> +
> +  nativeBuildInputs = [ file ];
> +
> +  src = compilerTar;

you should be able to just set `unpackCmd` to teach nix how to unpack the self-extracting zipfile.
