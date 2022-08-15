From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/languagetool-http: added services.languageToolHttp option
Date: Mon, 15 Aug 2022 12:02:08 +0000
Message-ID: <84115.rc945658910@nixpkgs.nixlore.dev>
In-Reply-To: <84115.patch.bcd463ce85cf@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev> <84115.patch.bcd463ce85cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115#discussion_r945658910
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
> @@ -0,0 +1,67 @@
> +{ config, pkgs, lib, ... }:
> +with lib;
> +let
> +  cfg = config.services.languageToolHttp;
> +  format = pkgs.formats.toml { };

Note that the config file is not TOML, but 
> a Java property file (one key=value entry per line)

(According to `languagetool-http-server --help`). This explains the problem with paths in the config, [as described below](https://github.com/NixOS/nixpkgs/pull/84115/files#r944408895).
