From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ZFS: Adding ZED configuration options
Date: Wed, 24 Jul 2019 10:10:05 +0000
Message-ID: <64306.rc306732977@nixpkgs.nixlore.dev>
In-Reply-To: <64306.patch.3d5daa99deff@nixpkgs.nixlore.dev>
References: <64306@nixpkgs.nixlore.dev> <64306.patch.3d5daa99deff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64306#discussion_r306732977
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -298,7 +496,125 @@ in
> [...]
> +          the mail program must be capable of reading a message body from stdin.
> +          Email will only be sent if an email address is defined.
> +          By default it will use pkgs.system-sendmail.
> +        '';
> +      };
> +
> +      email.options = mkOption {
> +        type = types.str;

`types.listOf types.str` is nicer for a list of commandline arguments.
