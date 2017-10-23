From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ltk: fix haskell-gi-overloading dependency
Date: Mon, 23 Oct 2017 18:17:18 +0000
Message-ID: <30462.rc146350501@nixpkgs.nixlore.dev>
In-Reply-To: <30462.rc146271788@nixpkgs.nixlore.dev>
References: <30462@nixpkgs.nixlore.dev> <30462.rc146271788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30462#discussion_r146350501
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -973,4 +973,13 @@ self: super: {
>    amqp-utils = super.amqp-utils.override {
>      amqp = dontCheck super.amqp_0_18_1;
>    };
> +
> +  # depends on haskell-gi-overloading-0.0
> +  ltk = doJailbreak super.ltk;

I committed a proper fix in d2f9dc4a3b79c575618b09f239c0ec3e26a371d7.
