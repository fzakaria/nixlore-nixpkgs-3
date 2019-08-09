From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ZFS: Adding ZED configuration options
Date: Fri, 09 Aug 2019 02:41:13 +0000
Message-ID: <64306.rc312311792@nixpkgs.nixlore.dev>
In-Reply-To: <64306.rc304014042@nixpkgs.nixlore.dev>
References: <64306@nixpkgs.nixlore.dev> <64306.rc304014042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64306#discussion_r312311792
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -299,7 +496,116 @@ in
> [...]
> +          Email will only be sent if value is defined.
> +        '';
> +      };
> +
> +      email.program = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        example = "mail";

Like `default = "${pkgs.system-sendmail}/bin/sendmail"`
