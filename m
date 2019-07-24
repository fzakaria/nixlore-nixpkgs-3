From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ZFS: Adding ZED configuration options
Date: Wed, 24 Jul 2019 14:12:55 +0000
Message-ID: <64306.rc306832500@nixpkgs.nixlore.dev>
In-Reply-To: <64306.rc306732321@nixpkgs.nixlore.dev>
References: <64306@nixpkgs.nixlore.dev> <64306.rc306732321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64306#discussion_r306832500
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -298,7 +496,125 @@ in
> [...]
> +          Enable the ZFS Event Daemon (ZED).
> +        '';
> +      };
> +
> +      debugLog = mkOption {
> +        default = null;
> +        type = types.nullOr types.path;
> +        example = "/tmp/zed.debug.log";

I think it's fine to diverge from upstream for that, so I'm for using /var/log/zed.debug.log too.

It might also make sense to just direct the debug log to stdout, so journalctl can pick it up and deal with it. Looking at my `journalctl -u zfs-zed -e` it seems that the normal logs are very quiet, so it might be okay to just combine them with the debug log. If so we can even remove this option here (users can still use `settings` if they want to change its location) because journalctl is the obvious place to look for logs, users shouldn't need any different value on NixOS.
