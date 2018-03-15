From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Thu, 15 Mar 2018 22:55:06 +0000
Message-ID: <36927.rc174956915@nixpkgs.nixlore.dev>
In-Reply-To: <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r174956915
X-GitHub-Login: bjornfor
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

You can pass strings directly to "openssh.authorizedKeys.keys" instead of writing files and passing them to "...keyFiles".
