From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentracker: init module
Date: Mon, 03 Oct 2016 14:51:03 +0000
Message-ID: <19176.rc81566030@nixpkgs.nixlore.dev>
In-Reply-To: <19176.rc81480381@nixpkgs.nixlore.dev>
References: <19176@nixpkgs.nixlore.dev> <19176.rc81480381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19176#discussion_r81566030
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/opentracker.nix b/nixos/modules/services/torrent/opentracker.nix
> @@ -0,0 +1,73 @@
> [...]
> +    options.services.opentracker = api;
> +    config = lib.mkIf cfg.enable imp;
> +  };
> +
> +  api = {
> +    enable = mkEnableOption "opentracker";
> +
> +    package = mkOption {

To use the latest version of opentracker without the need to override the package with nixpkgs.config.packageOverrides.

Right now the nixpkgs opentracker package is 2 years (2014-08-03 vs 2016-08-02) behind the latest commit and this option provides the ability to use a more current version instead.
