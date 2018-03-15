From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Thu, 15 Mar 2018 23:22:49 +0000
Message-ID: <36927.rc174961493@nixpkgs.nixlore.dev>
In-Reply-To: <36927.rc174956915@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.rc174956915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r174961493
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,492 @@
> [...]
> +      command = "borg serve ${restrictedArg} ${appendOnlyArg} ${quotaArg}";
> +    in
> +      ''command="${command}",restrict ${key}'';
> +
> +  mkUsersConfig = name: cfg: {
> +    users.${cfg.user} = {
> +      openssh.authorizedKeys.keyFiles = singleton
> +        (pkgs.writeText "borgbackup.${cfg.user}.authorized_keys" (concatStringsSep "\n"

I used `keyFiles` because I wasn't able to merge multiple `keys` options using `mkMerge`. But I tried again and it worked :D
