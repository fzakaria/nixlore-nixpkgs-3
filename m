From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Idris: fix "addEnvHooks: command not found" (#33820)
Date: Sun, 14 Jan 2018 21:55:06 +0000
Message-ID: <33838.rc161411368@nixpkgs.nixlore.dev>
In-Reply-To: <33838.rc161403828@nixpkgs.nixlore.dev>
References: <33838@nixpkgs.nixlore.dev> <33838.rc161403828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33838#discussion_r161411368
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/idris-modules/build-idris-package.nix b/pkgs/development/idris-modules/build-idris-package.nix
> @@ -2,26 +2,27 @@
>  #
>  # args: Additional arguments to pass to mkDerivation. Generally should include at least
>  #       name and src.
> -{ stdenv, idris, gmp }: args: stdenv.mkDerivation ({
> -  preHook = ''

I only looked through this very briefly so I might be missing something.

The preHook runs at the very start of `$stdenv/setup` only a few things like helpers and PATH are defined at this point. On the other had the postHook will run at the very end of `$stdenv/setup` when all of the phases, etc. are defined. This is still before all of the phases run but at this point `addEnvHooks` will be available, I think that will work without having to use a setup hook.
