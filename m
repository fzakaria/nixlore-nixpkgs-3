From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: init
Date: Thu, 11 Jul 2019 23:41:09 +0000
Message-ID: <60436.rc302782057@nixpkgs.nixlore.dev>
In-Reply-To: <60436.patch.976928daa2bf@nixpkgs.nixlore.dev>
References: <60436@nixpkgs.nixlore.dev> <60436.patch.976928daa2bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60436#discussion_r302782057
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tiddlywiki.nix b/nixos/modules/services/misc/tiddlywiki.nix
> @@ -0,0 +1,82 @@
> [...]
> +          Group = cfg.group;
> +          ExecStartPre = "-${exe} ${cfg.dataDir} --init server";
> +          ExecStart = "${exe} ${cfg.dataDir} --listen ${listenParams}";
> +          };
> +      };
> +    };
> +
> +    systemd.tmpfiles.rules = mkIf (cfg.user == "tiddlywiki") [

It might be convenient for the user to enable this unconditionally so the service doesn't crash if the directory doesn't exist already.
