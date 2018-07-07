From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Sat, 07 Jul 2018 10:55:47 +0000
Message-ID: <43133.rc200809340@nixpkgs.nixlore.dev>
In-Reply-To: <43133.rc200808933@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev> <43133.rc200808933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r200809340
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsignond/default.nix b/pkgs/development/libraries/gsignond/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  mesonFlags = [
> +    # Building documentation does not work in sandboxed environments
> +    "-D documentation=false"
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace meson.build \
> +    --replace "sysconf_dir = '/etc'" "sysconf_dir = 'etc/'"

Thought as much and @samueldr did to.
