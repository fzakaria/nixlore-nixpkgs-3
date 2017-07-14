From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: OpenJDK 9 ea
Date: Fri, 14 Jul 2017 01:44:58 +0000
Message-ID: <27194.rc127370070@nixpkgs.nixlore.dev>
In-Reply-To: <27194.rc126288226@nixpkgs.nixlore.dev>
References: <27194@nixpkgs.nixlore.dev> <27194.rc126288226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27194#discussion_r127370070
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/9.nix b/pkgs/development/compilers/openjdk/9.nix
> @@ -0,0 +1,255 @@
> [...]
> +      EOF
> +    '';
> +
> +    postFixup = ''
> +      # Build the set of output library directories to rpath against
> +      LIBDIRS=""
> +      for output in $outputs; do
> +        LIBDIRS="$(find $(eval echo \$$output) -name \*.so\* -exec dirname {} \; | sort | uniq | tr '\n' ':'):$LIBDIRS"

I don't see any variants of `eval` in the `bash` manpage ... ?
