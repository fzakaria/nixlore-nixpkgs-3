From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: cleanup darwin bootstrapping
Date: Mon, 16 Jul 2018 22:15:18 +0000
Message-ID: <43561.rc202841840@nixpkgs.nixlore.dev>
In-Reply-To: <43561.rc202535690@nixpkgs.nixlore.dev>
References: <43561@nixpkgs.nixlore.dev> <43561.rc202535690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43561#discussion_r202841840
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -303,16 +323,7 @@ in rec {
>      extraPreHook = ''
>        export PATH_LOCALE=${pkgs.darwin.locale}/share/locale
>      '';
> -    overrides = lib.composeExtensions persistent (self: super: {
> -      # Hack to make sure we don't link ncurses in bootstrap tools. The proper
> -      # solution is to avoid passing -L/nix-store/...-bootstrap-tools/lib,
> -      # quite a sledgehammer just to get the C runtime.
> -      gettext = super.gettext.overrideAttrs (old: {

You mean not part of `persistent`? I gather to separate concerns: we aren't "persisting" anything with this override.
