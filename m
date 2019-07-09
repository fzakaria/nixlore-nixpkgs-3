From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakounePlugins.kak-ansi: init at 0.2.1
Date: Tue, 09 Jul 2019 20:00:06 +0000
Message-ID: <64310.rc301767896@nixpkgs.nixlore.dev>
In-Reply-To: <64310.r259726808@nixpkgs.nixlore.dev>
References: <64310@nixpkgs.nixlore.dev> <64310.r259726808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64310#discussion_r301767896
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins.nix b/pkgs/applications/editors/kakoune/plugins.nix
> @@ -1,5 +1,42 @@
> -{ parinfer-rust }:
> +{ stdenv, parinfer-rust, fetchFromGitHub }:
>  
>  {
>    inherit parinfer-rust;
> +
> +  kak-ansi = stdenv.mkDerivation rec {

I think this should go in its own file and be called with `callPackage`. See weechatScripts for an example.
