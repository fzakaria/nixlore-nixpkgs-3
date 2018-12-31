From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: 1.9 -> 1.10
Date: Mon, 31 Dec 2018 12:53:38 +0000
Message-ID: <53091.rc244582193@nixpkgs.nixlore.dev>
In-Reply-To: <53091.patch.06dc418292f6@nixpkgs.nixlore.dev>
References: <53091@nixpkgs.nixlore.dev> <53091.patch.06dc418292f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53091#discussion_r244582193
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/gzip/default.nix b/pkgs/tools/compression/gzip/default.nix
> @@ -15,10 +15,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ xz.bin ];
>  
> -  # In stdenv-linux, prevent a dependency on bootstrap-tools.
> -  makeFlags = "SHELL=/bin/sh GREP=grep";
> -
> -  doCheck = false; # fails

The line might perhaps serve as documentation why checks aren't done, but no strong opinion from me~n~ on that.  EDIT: we can add "pure" comments any time later.
