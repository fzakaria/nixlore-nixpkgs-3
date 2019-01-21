From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 17:02:52 +0000
Message-ID: <54425.rc249525204@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc249491369@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc249491369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249525204
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sr-ht/todo.nix b/pkgs/applications/version-management/sr-ht/todo.nix
> @@ -0,0 +1,39 @@
> [...]
> +    pystache
> +  ];
> +
> +  PKGVER = version;
> +  SRHT_PATH = "${srht}/${python3Packages.python.sitePackages}/srht";
> +
> +  # Exception: Config option [meta.sr.ht] origin not found
> +  doCheck = false;

Don't actually know how to fix this but by following the stack trace, it seems like it required a working server? Or at least a configuration file that is present at `/etc/sr.ht/config.ini` or `config.ini`. https://git.sr.ht/~sircmpwn/core.sr.ht/tree/master/srht/config.py#L9
