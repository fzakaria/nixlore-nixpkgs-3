From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ltk: fix haskell-gi-overloading dependency
Date: Mon, 23 Oct 2017 14:35:34 +0000
Message-ID: <30462.rc146286070@nixpkgs.nixlore.dev>
In-Reply-To: <30462.rc146271788@nixpkgs.nixlore.dev>
References: <30462@nixpkgs.nixlore.dev> <30462.rc146271788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30462#discussion_r146286070
X-GitHub-Login: flokli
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

Well, I didn't do much haskell at all so far, so this all is magic to me :-D

I only came across this when changing an input much further down the chain, which triggered a rebuild of `ltk` and all the things behind it.

Building `ltk` seems to have always failed, due to the package from hackage depending on `haskell-gi-overloading`, which seems to not satisfy `haskell-gi-overloading-0.0`, which is why I jailbreaked it to use `0.1`

Using both `haskell-gi-overloading-0.0` and `haskell-gi-overloading-0.1` fails when building `leksah`, see comment 2 of this PR, so that's why I jailbreaked `leksah` too, to build both with 0.1, which apparently makes `leksah` build and run.

So what would be the right way to fix this? Overriding `libraryHaskellDepends` for package `ltk` to the `0.1` version? I fear this will still lead to similar problems as in comment 2.
