From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-rime: Init at 1.4.0
Date: Sun, 19 Jan 2020 14:53:09 +0000
Message-ID: <77877.rc368299955@nixpkgs.nixlore.dev>
In-Reply-To: <77877.rc368299237@nixpkgs.nixlore.dev>
References: <77877@nixpkgs.nixlore.dev> <77877.rc368299237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77877#discussion_r368299955
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  # FIXME: Replace brise (deprecated) with rime/plum
> +  buildInputs = [ pkgconfig cmake librime ibus libnotify brise ];
> +
> +  # cmake cannont automatically find our nonstandard brise install location
> +  cmakeFlags = [ "-DRIME_DATA_DIR=${brise}/share/rime-data" ];
> +
> +  # Copied from Makefile as cmake will override it
> +  installPhase = ''

Then the comment should read CMake build scripts do not provide install target, or something.
Also it should be possible to use something like:

```
installFlags = [
  "-f" "../Makefile"
  "PREFIX=${placeholder ''out''}"
  "builddir=." # maybe not necessary not sure if make -f works relative to $PWD or the Makefile
];
```
