From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: init
Date: Tue, 16 Jul 2019 15:04:24 +0000
Message-ID: <60436.rc303961582@nixpkgs.nixlore.dev>
In-Reply-To: <60436.rc302782057@nixpkgs.nixlore.dev>
References: <60436@nixpkgs.nixlore.dev> <60436.rc302782057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60436#discussion_r303961582
X-GitHub-Login: flokli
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

I think pointing `dataDir` deep inside a users' home is out of scope of this PR - supporting something like this would need to be solved in a way more generic fashion, if desired at all.

One idea that came up during all the `PermissionsStartOnly` refactors was to use `StateDirectory` in the nixos service configuration, and expose some helper nixos option bind-mounting the "real location" to it - that might work with homedirs too - but that's just brainstorming for now and not completely thought through.

Do we need to expose `dataDir` on the first iteration of this PR? Otherwise, I'd suggest to leave it to `/var/lib/tiddlywiki` for now, as it'll simplify the module code, and home directories currently don't work anyways.
