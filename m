From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: init
Date: Sun, 07 Jul 2019 00:44:54 +0000
Message-ID: <60436.rc300846058@nixpkgs.nixlore.dev>
In-Reply-To: <60436.patch.976928daa2bf@nixpkgs.nixlore.dev>
References: <60436@nixpkgs.nixlore.dev> <60436.patch.976928daa2bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60436#discussion_r300846058
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tiddlywiki.nix b/nixos/modules/services/misc/tiddlywiki.nix
> @@ -0,0 +1,80 @@
> [...]
> +      default = "tiddlywiki";
> +      description = "Group under which TiddlyWiki runs.";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd = {
> +      packages = [ package ];

I'm not familiar with this option, but the documentation states:
> Packages providing systemd units.

This package doesn't provide a systemd unit.
