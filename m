From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xapian: fixup darwin
Date: Sun, 14 May 2017 19:19:07 +0000
Message-ID: <25774.rc116388562@nixpkgs.nixlore.dev>
In-Reply-To: <25774.rc116374183@nixpkgs.nixlore.dev>
References: <25774@nixpkgs.nixlore.dev> <25774.rc116374183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25774#discussion_r116388562
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xapian/default.nix b/pkgs/development/libraries/xapian/default.nix
> @@ -18,6 +18,13 @@ let
>  
>      doCheck = true;
>  
> +    # the configure script thinks that Darwin has ___exp10
> +    # but it’s not available on my systems (or hydra apparently)
> +    postConfigure = stdenv.lib.optionalString stdenv.isDarwin ''
> +      substituteInPlace config.h \
> +        --replace "#define HAVE___EXP10 1" "#undef HAVE___EXP10"

"exp10" is a glibc extension, but *BSD usually provide "__exp10":

http://www.manpagez.com/man/3/__exp10/

I don't know why it's broken on macOS now, but this seems to fix it.
