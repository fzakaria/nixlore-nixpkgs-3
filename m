From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Idris: fix "addEnvHooks: command not found" (#33820)
Date: Sun, 14 Jan 2018 17:06:59 +0000
Message-ID: <33838.rc161403828@nixpkgs.nixlore.dev>
In-Reply-To: <33838.patch.f87aab887563@nixpkgs.nixlore.dev>
References: <33838@nixpkgs.nixlore.dev> <33838.patch.f87aab887563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33838#discussion_r161403828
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

have you tried `postHook`, that runs after the default setup.sh but before `genericBuild`
