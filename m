From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gstreamer-1.16.0
Date: Wed, 01 May 2019 16:25:10 +0000
Message-ID: <54398.rc280126164@nixpkgs.nixlore.dev>
In-Reply-To: <54398.patch.3be4c04a6c36@nixpkgs.nixlore.dev>
References: <54398@nixpkgs.nixlore.dev> <54398.patch.3be4c04a6c36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54398#discussion_r280126164
X-GitHub-Login: jtojnar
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

We have the header in `libmpc/mpcdec.h` instead of `mpc/mpcdec.h` like [Arch does](https://www.archlinux.org/packages/extra/x86_64/libmpcdec/). Not sure who is at fault.
