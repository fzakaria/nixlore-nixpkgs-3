From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ZFS: Adding ZED configuration options
Date: Wed, 24 Jul 2019 10:08:32 +0000
Message-ID: <64306.rc306732321@nixpkgs.nixlore.dev>
In-Reply-To: <64306.patch.3d5daa99deff@nixpkgs.nixlore.dev>
References: <64306@nixpkgs.nixlore.dev> <64306.patch.3d5daa99deff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64306#discussion_r306732321
X-GitHub-Login: Mic92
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

`/tmp` is not a good example for writing log files as unprivileged users could add symlinks. `/var/log/zed.debug.log` would be a better option. Does upstream suggest a value here?
