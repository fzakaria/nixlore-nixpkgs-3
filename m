From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buku: 3.7 -> 3.8
Date: Wed, 15 Aug 2018 22:37:34 +0000
Message-ID: <45033.rc210431258@nixpkgs.nixlore.dev>
In-Reply-To: <45033.rc210338327@nixpkgs.nixlore.dev>
References: <45033@nixpkgs.nixlore.dev> <45033.rc210338327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45033#discussion_r210431258
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5391,6 +5397,8 @@ in {
>  
>    flask_oauthlib = callPackage ../development/python-modules/flask-oauthlib { };
>  
> +  flask_paginate = callPackage ../development/python-modules/flask-paginate { };

I think it's somewhat of a policy to prefer `_` over `-` in nixpkgs, because using whatever the package is using gets confusing fast ("Why does foo_bar not exist, oh right it's foo-bar", "Why does bar-foo not exist, oh right it's bar_foo").
