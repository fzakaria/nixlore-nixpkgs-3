From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fverb: init at unstable-2020-06-09
Date: Thu, 11 Jun 2020 07:21:45 +0000
Message-ID: <85776.rc438591131@nixpkgs.nixlore.dev>
In-Reply-To: <85776.rc429536230@nixpkgs.nixlore.dev>
References: <85776@nixpkgs.nixlore.dev> <85776.rc429536230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85776#discussion_r438591131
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

You mean you don't know why some packages do and some don't need PREFIX to be set manually?

Yes.

I _think_ that stdenv's builder sets the prefix only via `./configure --prefix` and not straight when calling `make` - maybe that's the reason only some packages need `PREFIX` to be set manually.
