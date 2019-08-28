From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openrazer: init at 2.6.0
Date: Wed, 28 Aug 2019 20:02:34 +0000
Message-ID: <64552.rc318766907@nixpkgs.nixlore.dev>
In-Reply-To: <64552.patch.d2c4d4d6b69d@nixpkgs.nixlore.dev>
References: <64552@nixpkgs.nixlore.dev> <64552.patch.d2c4d4d6b69d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64552#discussion_r318766907
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openrazer/daemon.nix b/pkgs/development/python-modules/openrazer/daemon.nix
> @@ -0,0 +1,52 @@
> [...]
> +    setproctitle
> +  ];
> +
> +  postBuild = ''
> +    DESTDIR="$out" PREFIX="" make install manpages
> +  '';
> +
> +  meta.description = "An entirely open source user-space daemon that allows you to manage your Razer peripherals on GNU/Linux";

The `meta` from `common` will be cleaned when you do this. You need `meta = common.meta // { description = ...; }` instead, same for the other packages
