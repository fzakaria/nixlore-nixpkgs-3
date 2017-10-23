From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ltk: fix haskell-gi-overloading dependency
Date: Mon, 23 Oct 2017 18:16:16 +0000
Message-ID: <30462.rc146350229@nixpkgs.nixlore.dev>
In-Reply-To: <30462.patch.5df540bc05cd@nixpkgs.nixlore.dev>
References: <30462@nixpkgs.nixlore.dev> <30462.patch.5df540bc05cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30462#discussion_r146350229
X-GitHub-Login: peti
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

I very much doubt that leksah is going work after this. The test suite fails because leksah has broken assumptions about the underlying Cabal library. Those won't magically fix themselves by disabling the test suite. I would REALLY recommend that you report this issue upstream.
