From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: cleanup darwin bootstrapping
Date: Sun, 15 Jul 2018 08:48:09 +0000
Message-ID: <43561.rc202535690@nixpkgs.nixlore.dev>
In-Reply-To: <43561.patch.93c34c761636@nixpkgs.nixlore.dev>
References: <43561@nixpkgs.nixlore.dev> <43561.patch.93c34c761636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43561#discussion_r202535690
X-GitHub-Login: LnL7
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

@Ericson2314 why was it composed like this?
