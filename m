From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Sun, 18 Mar 2018 23:16:47 +0000
Message-ID: <36927.rc175308898@nixpkgs.nixlore.dev>
In-Reply-To: <36927.rc175308680@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.rc175308680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r175308898
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,579 @@
> [...]
> +            default = "";
> +          };
> +
> +          postCreate = mkOption {
> +            type = types.lines;
> +            description = ''
> +              Shell commands to run after <command>borg create</command>. The name
> +              of the created archive is stored in <literal>$achiveName</literal>.

I thought that style was more common for bash variables. But I can indeed change that back if you want.
