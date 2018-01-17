From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add packages for suricata
Date: Wed, 17 Jan 2018 06:49:56 +0000
Message-ID: <33886.rc161968072@nixpkgs.nixlore.dev>
In-Reply-To: <33886.patch.81616589f57e@nixpkgs.nixlore.dev>
References: <33886@nixpkgs.nixlore.dev> <33886.patch.81616589f57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33886#discussion_r161968072
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ids/suricata/default.nix b/pkgs/applications/networking/ids/suricata/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +, libyaml
> +, luajit
> +, nspr
> +, nss
> +, pcre
> +, python
> +, zlib
> +, redisSupport ? false, redis, hiredis

If Redis support is optional, it would make sense to mark `redis` and `hiredis` attributes optional as well:

```
, redisSupport ? false, redis ? null, hiredis ? null
```

Same with `rustSupport`.
