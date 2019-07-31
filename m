From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-ctags: 2018-07-23 -> 2019-07-24
Date: Wed, 31 Jul 2019 11:48:17 +0000
Message-ID: <65594.rc309175462@nixpkgs.nixlore.dev>
In-Reply-To: <65594.rc309041402@nixpkgs.nixlore.dev>
References: <65594@nixpkgs.nixlore.dev> <65594.rc309041402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65594#discussion_r309175462
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/universal-ctags/default.nix b/pkgs/development/tools/misc/universal-ctags/default.nix
> @@ -21,6 +21,11 @@ stdenv.mkDerivation rec {
>  
>    configureFlags = [ "--enable-tmpdir=/tmp" ];
>  
> +  postPatch = ''
> +    substituteInPlace main/options.c \
> +      --replace "printf (\"  Compiled: %s, %s\n\", __DATE__, __TIME__);" ""

It's to remove non-determinism, because those macros embed the compilation time in the binary. I added a comment
