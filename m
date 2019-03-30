From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ir-standard-fonts: init at d36727d
Date: Sat, 30 Mar 2019 23:32:03 +0000
Message-ID: <57943.rc270645029@nixpkgs.nixlore.dev>
In-Reply-To: <57943.patch.ae3baceac275@nixpkgs.nixlore.dev>
References: <57943@nixpkgs.nixlore.dev> <57943.patch.ae3baceac275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57943#discussion_r270645029
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/ir-standard-fonts/default.nix b/pkgs/data/fonts/ir-standard-fonts/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "ir-standard-fonts";

The package name should follow the [package naming guidelines](https://nixos.org/nixpkgs/manual/#sec-package-naming). I.e., please change this line like so:

```suggestion
  name = "ir-standard-fonts-unstable-2017-01-21";
```
