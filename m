From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mididings package
Date: Thu, 22 Nov 2018 11:23:34 +0000
Message-ID: <50898.rc235690541@nixpkgs.nixlore.dev>
In-Reply-To: <50898.rc235568512@nixpkgs.nixlore.dev>
References: <50898@nixpkgs.nixlore.dev> <50898.rc235568512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50898#discussion_r235690541
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mididings/default.nix b/pkgs/development/python-modules/mididings/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +, alsaLib
> +, pkgconfig
> +, glib
> +, boost
> +, python36Packages
> +}:
> +
> +buildPythonPackage rec {

No, in that case it needs to stay in `python-modules`. Note, however, that `python36Packages` can't be an argument.
