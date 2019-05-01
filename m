From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gstreamer-1.16.0
Date: Wed, 01 May 2019 21:57:12 +0000
Message-ID: <54398.rc280231002@nixpkgs.nixlore.dev>
In-Reply-To: <54398.rc280126164@nixpkgs.nixlore.dev>
References: <54398@nixpkgs.nixlore.dev> <54398.rc280126164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54398#discussion_r280231002
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -85,6 +137,38 @@ stdenv.mkDerivation rec {
> [...]
> +    "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
> +
> +    "-Ddts=disabled" # required `libdca` library not packaged in nixpkgs as of writing, and marked as "BIG FAT WARNING: libdca is still in early development"
> +    "-Dfaac=${if faacSupport then "enabled" else "disabled"}"
> +    "-Dgsm=disabled" # as of writing, with `gsm` in `buildInputs` we get "GSM plugin is enabled: found libgsm but no headers"; gsm packaging problem?
> +    "-Diqa=disabled" # required `dssim` library not packaging in nixpkgs as of writing
> +    "-Dmsdk=disabled" # not packaged in nixpkgs as of writing / no Windows support
> +    "-Dmusepack=disabled" # as of writing, with `libmpcdec` in `buildInputs` we get "Could not find libmpcdec header files, but Musepack was enabled via options"; libmpcdec packaging problem?

The situation looks difficult. There are apparently 2 things called `libmpcdec` from the same author:

* http://svn.musepack.net/libmpcdec/trunk/src/
* http://svn.musepack.net/libmpc/trunk/include/mpc/

I'll postpone this for now and add a comment.
