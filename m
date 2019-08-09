From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ZFS: Adding ZED configuration options
Date: Fri, 09 Aug 2019 02:38:38 +0000
Message-ID: <64306.rc312311442@nixpkgs.nixlore.dev>
In-Reply-To: <64306.rc306732977@nixpkgs.nixlore.dev>
References: <64306@nixpkgs.nixlore.dev> <64306.rc306732977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64306#discussion_r312311442
X-GitHub-Login: infinisil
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

Usually command line tools don't care about the order of options, and `listOf str` keeps everything in order anyways, it just concatenates all assignments together. Also it can deal with escaping properly, which might be very important here since this will be used by data received from arbitrary mail subjects and such.
