From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: add mesonpep517 as build system
Date: Mon, 04 Nov 2019 16:36:02 +0000
Message-ID: <72784.rc342147357@nixpkgs.nixlore.dev>
In-Reply-To: <72784.patch.ef8ce71aa9f5@nixpkgs.nixlore.dev>
References: <72784@nixpkgs.nixlore.dev> <72784.patch.ef8ce71aa9f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72784#discussion_r342147357
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mesonpep517/default.nix b/pkgs/development/python-modules/mesonpep517/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  #   substituteInPlace mesonpep517/buildapi.py \
> +  #     --replace "'meson'" "'${meson}/bin/meson'" \
> +  #     --replace "'ninja'" "'${ninja}/bin/ninja'"      
> +  # '';
> +
> +  propagatedNativeBuildInputs = [ meson ninja ];
> +
> +  # This should be propagated as long as meson comes with a hook.

I am starting to get an increasing dislike of packages *including* a setup hook when you do not want it. Maybe we should split it off, that is into a `meson` and `mesonHook`.
