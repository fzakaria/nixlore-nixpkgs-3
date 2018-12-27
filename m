From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix firefox sync-server
Date: Thu, 27 Dec 2018 15:19:35 +0000
Message-ID: <52654.rc244171920@nixpkgs.nixlore.dev>
In-Reply-To: <52654.patch.36b9c57d7178@nixpkgs.nixlore.dev>
References: <52654@nixpkgs.nixlore.dev> <52654.patch.36b9c57d7178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52654#discussion_r244171920
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/serversyncstorage/default.nix b/pkgs/development/python-modules/serversyncstorage/default.nix
> @@ -13,29 +12,46 @@
> [...]
> +    webtest
>    ];
>  
> -  meta = {
> -    broken = true; # 2018-11-04
> +  postPatch = ''
> +    # conflict between WSGIProxy & WSGIProxy2 required by webtest
> +    # (which is required by pyramid_hawkauth)

This comment does not make sense
