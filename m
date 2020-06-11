From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fverb: init at unstable-2020-06-09
Date: Thu, 11 Jun 2020 06:35:10 +0000
Message-ID: <85776.rc438571324@nixpkgs.nixlore.dev>
In-Reply-To: <85776.rc429536230@nixpkgs.nixlore.dev>
References: <85776@nixpkgs.nixlore.dev> <85776.rc429536230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85776#discussion_r438571324
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fverb/default.nix b/pkgs/applications/audio/fverb/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, fetchFromGitHub
> +, faust2lv2
> +}:
> +stdenv.mkDerivation rec {
> +
> +  pname = "fverb";
> +  # no release yet:
> +  version = "unstable-2020-04-04";

> Do you know why some packages need ...

It's likely that all of the options will work for these packages. The difference is a subtlety:

- `PREFIX=$out` is interpreted by the shell, thanks to the fact that `$out` is an environmental variable available during the build.
- `${placeholder "out"}` is evaluated by Nix it self, during the evaluation of all strings in the arguments of `mkDerivation`.
- `PREFIX=$(out)` (you didn't list this option) is evaluated by `make`, and it works thanks to the fact that `$out` is an environmental variable available during build.

> Most packages don't need any of that, because nix sets PREFIX automatically

I don't know why is that, but it's a bit common to do that.
