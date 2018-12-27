From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix firefox sync-server
Date: Thu, 27 Dec 2018 15:20:40 +0000
Message-ID: <52654.rc244172097@nixpkgs.nixlore.dev>
In-Reply-To: <52654.patch.289188bf5591@nixpkgs.nixlore.dev>
References: <52654@nixpkgs.nixlore.dev> <52654.patch.289188bf5591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52654#discussion_r244172097
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/syncserver/default.nix b/pkgs/development/python-modules/syncserver/default.nix
> @@ -16,18 +17,26 @@
> [...]
>      cornice gunicorn pyramid requests simplejson sqlalchemy mozsvc tokenserver
>      serversyncstorage configparser
>    ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Run-Your-Own Firefox Sync Server";
> +    homepage = "https://github.com/mozilla-services/syncserver";
> +    platforms = platforms.unix;

```suggestion
```
