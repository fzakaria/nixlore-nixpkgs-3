From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: init
Date: Sat, 13 Jul 2019 15:09:41 +0000
Message-ID: <60436.rc303208539@nixpkgs.nixlore.dev>
In-Reply-To: <60436.rc302782057@nixpkgs.nixlore.dev>
References: <60436@nixpkgs.nixlore.dev> <60436.rc302782057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60436#discussion_r303208539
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

I'm not quite sure I follow... in my example the `wiki` directory is owned by `root:root`, which is what I would expect in this case. There is no problem. The `path` subdirectory is also as I would expect - owned by `aaron:users`, as I specified.

At the moment I'm not sure why this doesn't work after reboot, but if I had to guess I would wonder if it has to do how/when `systemd-tmpfiles` is called during boot time on NixOS...

@flokli @arianvp @nh2 @fpletz @andir @erikarvstedt Any ideas on this one?
