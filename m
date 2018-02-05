From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/freeradius : init - Added freeradius service
Date: Mon, 05 Feb 2018 08:23:00 +0000
Message-ID: <34587.rc165904411@nixpkgs.nixlore.dev>
In-Reply-To: <34587.rc165840409@nixpkgs.nixlore.dev>
References: <34587@nixpkgs.nixlore.dev> <34587.rc165840409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34587#discussion_r165904411
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/freeradius.nix b/nixos/modules/services/networking/freeradius.nix
> @@ -0,0 +1,77 @@
> [...]
> +      description = ''
> +        Whether to enable the freeradius server.
> +      '';
> +    };
> +
> +    configDir = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;

Done.

I used `ProtectSystem=full` because I had difficulties with `ReadWritePaths=` :
- the pre-start would fail `freeradius.service: Failed at step NAMESPACE spawning /nix/store/z0ppd98vmw50pc2fj6ycc71ayxvzyqsr-unit-script/bin/freeradius-pre-start: No such file or directory`
- I added ReadOnlyPaths="/nix/store" but it didn't solve the issue
- also, radius may need to write files (to /var/log/radius and maybe others), so it didn't seem wise (at least until we generate the freeradius configuration from nixos expressions).
