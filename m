From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: cleanup darwin bootstrapping
Date: Mon, 16 Jul 2018 22:13:40 +0000
Message-ID: <43561.rc202841496@nixpkgs.nixlore.dev>
In-Reply-To: <43561.patch.93c34c761636@nixpkgs.nixlore.dev>
References: <43561@nixpkgs.nixlore.dev> <43561.patch.93c34c761636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43561#discussion_r202841496
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -281,6 +292,15 @@ in rec {
>          ncurses libffi zlib gmp pcre gnugrep
>          coreutils findutils diffutils patchutils;
>  
> +      # Hack to make sure we don't link ncurses in bootstrap tools. The proper
> +      # solution is to avoid passing -L/nix-store/...-bootstrap-tools/lib,
> +      # quite a sledgehammer just to get the C runtime.

Yes eventually let's change bootstrap tools to keep builds separate rather than going FHS for no reason whatsoever!
