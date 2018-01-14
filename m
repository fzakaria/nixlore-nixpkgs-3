From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Idris: fix "addEnvHooks: command not found" (#33820)
Date: Sun, 14 Jan 2018 21:39:09 +0000
Message-ID: <33838.rc161410937@nixpkgs.nixlore.dev>
In-Reply-To: <33838.rc161403828@nixpkgs.nixlore.dev>
References: <33838@nixpkgs.nixlore.dev> <33838.rc161403828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33838#discussion_r161410937
X-GitHub-Login: pbogdan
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

Please forgive my ignorance but now I'm curious - how would this part https://github.com/NixOS/nixpkgs/pull/33838/files#diff-852bb06e74b1ca7f9271dc4dd42aaca9R20 be implemented when using `postHook`? (and sorry for the noise - I'm struggling to figure out how the various pieces fit together here).
