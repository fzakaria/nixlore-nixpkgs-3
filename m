From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Mon, 06 Nov 2017 13:28:39 +0000
Message-ID: <30882.rc149077925@nixpkgs.nixlore.dev>
In-Reply-To: <30882.rc149077229@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev> <30882.rc149077229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r149077925
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgcrypt/default.nix b/pkgs/development/libraries/libgcrypt/default.nix
> @@ -36,8 +38,11 @@ stdenv.mkDerivation rec {
>      mkdir -p $out/lib
>      cp src/.libs/libgcrypt.20.dylib $out/lib
>    '';
> +  configureFlags = [
> +    ''--with-libgpg-error-prefix=${libgpgerror.dev.outPath}''
> +  ];

I had a look at the git repo of libgcrypt and i meant [libgcrypt/mpi](https://git.gnupg.org/cgi-bin/gitweb.cgi?p=libgcrypt.git;a=tree;f=mpi;h=17a9cb267cbfa8e7f2e2ba7f1fe8f1b8f767a78e;hb=HEAD) in my previous comment.
