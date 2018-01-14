From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Idris: fix "addEnvHooks: command not found" (#33820)
Date: Sun, 14 Jan 2018 22:59:52 +0000
Message-ID: <33838.rc161413194@nixpkgs.nixlore.dev>
In-Reply-To: <33838.rc161403828@nixpkgs.nixlore.dev>
References: <33838@nixpkgs.nixlore.dev> <33838.rc161403828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33838#discussion_r161413194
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

@LnL7 thank you! It seems to me that `addEnvHooks` would be available in `postHook` but at the point `postHook` adds hooks via  `addEnvHooks` said hooks would have been executed already?

What I'm trying to say is that adding a hook via `addEnvHooks` in `postHook` seems to be too late for it to execute.

(apologies for derailing the discussion, I will shut up now 😆)
