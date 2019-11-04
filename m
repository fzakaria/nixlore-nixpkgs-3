From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: add mesonpep517 as build system
Date: Mon, 04 Nov 2019 16:49:43 +0000
Message-ID: <72784.rc342154639@nixpkgs.nixlore.dev>
In-Reply-To: <72784.patch.ef8ce71aa9f5@nixpkgs.nixlore.dev>
References: <72784@nixpkgs.nixlore.dev> <72784.patch.ef8ce71aa9f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72784#discussion_r342154639
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mesonpep517/default.nix b/pkgs/development/python-modules/mesonpep517/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, meson
> +, ninja
> +, intreehooks
> +, pytoml
> +, pythonOlder
> +}:
> +
> +# TODO: offer meson as a Python package so we have dist-info folder.

It's silly, actually. We need it is as a Python package if packages start adding it as a build system requirement. However, it should not be needed considering meson is only an *application*; they do not actually import it.
