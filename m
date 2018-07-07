From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosdepth: init 0.2.3
Date: Sat, 07 Jul 2018 21:22:30 +0000
Message-ID: <43096.rc200822442@nixpkgs.nixlore.dev>
In-Reply-To: <43096.patch.59141de608a0@nixpkgs.nixlore.dev>
References: <43096@nixpkgs.nixlore.dev> <43096.patch.59141de608a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43096#discussion_r200822442
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/mosdepth/default.nix b/pkgs/applications/science/biology/mosdepth/default.nix
> @@ -0,0 +1,43 @@
> +{stdenv, fetchFromGitHub, nim, htslib, patchelf, pcre}:
> +
> +with { inherit (stdenv.lib) makeLibraryPath; };

Remove this, and use `stdenv.lib.makeLibraryPath` directly.

Also, place a `let in` here and move the `hts-nim` and `docopt` sources here. Something like

```nix
{stdenv, fetchFromGitHub, nim, htslib, patchelf, pcre}:

let
  hts-nim = fetchFromGitHub {
    # ...
  };
  docopt = fetchFromGitHub {
    # ...
  };
in

stdenv.mkDerivation rec { ...
```
