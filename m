From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ZFS: Adding ZED configuration options
Date: Thu, 08 Aug 2019 06:54:43 +0000
Message-ID: <64306.rc311879742@nixpkgs.nixlore.dev>
In-Reply-To: <64306.rc306732977@nixpkgs.nixlore.dev>
References: <64306@nixpkgs.nixlore.dev> <64306.rc306732977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64306#discussion_r311879742
X-GitHub-Login: sjau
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

But they need to be in a given order according to the mail program being used. So I think types.listOf types.str is less usefull in this case.
