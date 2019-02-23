From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sat, 23 Feb 2019 18:39:44 +0000
Message-ID: <56227.rc259588567@nixpkgs.nixlore.dev>
In-Reply-To: <56227.patch.5a455a58aae1@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev> <56227.patch.5a455a58aae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#discussion_r259588567
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -83,12 +103,20 @@ in let
> [...]
> +  #
> +  # NB!!! This thing gets its `config` argument from `args`, i.e. it's actually
> +  # `config0`. It is important to keep it to `config0` format (as opposed to the
> +  # result of `evalModules`, i.e. the `config` variable above) throughout all
> +  # nixpkgs evaluation since the above function `config0 -> config` implemented
> +  # via `evalModules` is not idempotent. In other words, if you add `config` to
> +  # `newArgs`, expect strange very hard to debug errors! (Yes, I'm speaking from
> +  # experince here.)

```suggestion
  # experience here.)
```
