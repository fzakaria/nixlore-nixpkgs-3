From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ltk: fix haskell-gi-overloading dependency
Date: Sat, 28 Oct 2017 00:32:56 +0000
Message-ID: <30462.rc147540361@nixpkgs.nixlore.dev>
In-Reply-To: <30462.rc146350229@nixpkgs.nixlore.dev>
References: <30462@nixpkgs.nixlore.dev> <30462.rc146350229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30462#discussion_r147540361
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -973,4 +973,13 @@ self: super: {
> [...]
>      amqp = dontCheck super.amqp_0_18_1;
>    };
> +
> +  # depends on haskell-gi-overloading-0.0
> +  ltk = doJailbreak super.ltk;
> +
> +  # tests fail
> +  leksah-server = dontCheck super.leksah-server;

I opened https://github.com/leksah/leksah-server/issues/15. Also tried https://github.com/leksah/leksah-server/commit/c9bec9012db4cde04cb47e13849010a1d2d8f85e, but output still looks the same after applying this patch.
