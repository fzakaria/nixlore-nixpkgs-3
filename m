From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ZFS: Adding ZED configuration options
Date: Wed, 24 Jul 2019 10:29:54 +0000
Message-ID: <64306.rc306740608@nixpkgs.nixlore.dev>
In-Reply-To: <64306.rc306732321@nixpkgs.nixlore.dev>
References: <64306@nixpkgs.nixlore.dev> <64306.rc306732321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64306#discussion_r306740608
X-GitHub-Login: sjau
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

They do. I adhered to upstream:

https://github.com/zfsonlinux/zfs/blob/master/cmd/zed/zed.d/zed.rc#L10
