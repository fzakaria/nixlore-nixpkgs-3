From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python beaker: 1.8.0 -> 1.10.1 fix building on hydra
Date: Sun, 31 Mar 2019 02:24:49 +0000
Message-ID: <58231.rc270647684@nixpkgs.nixlore.dev>
In-Reply-To: <58231.rc269527866@nixpkgs.nixlore.dev>
References: <58231@nixpkgs.nixlore.dev> <58231.rc269527866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58231#discussion_r270647684
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beaker/default.nix b/pkgs/development/python-modules/beaker/default.nix
> @@ -2,42 +2,67 @@
> [...]
> +    webtest
> +    pylibmc
> +    memcached
> +    redis
> +    pymongo
> +  ];
> +
> +  prePatch = (if isPy3k then ''

Should be changed now
