From: "nbardiuk" <nbardiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: init
Date: Tue, 16 Jul 2019 22:17:01 +0000
Message-ID: <60436.rc304148588@nixpkgs.nixlore.dev>
In-Reply-To: <60436.rc302782057@nixpkgs.nixlore.dev>
References: <60436@nixpkgs.nixlore.dev> <60436.rc302782057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60436#discussion_r304148588
X-GitHub-Login: nbardiuk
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

I've replaced user/group configuration with DynamicUser and replaced dataDir with StateDirectory. I agree that those settings are not essential for now
