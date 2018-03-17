From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Sat, 17 Mar 2018 09:49:03 +0000
Message-ID: <36927.rc175253609@nixpkgs.nixlore.dev>
In-Reply-To: <36927.rc175253577@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.rc175253577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r175253609
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,531 @@
> [...]
> +        ++ mapAttrsToList mkKeysAssertion repos;
> +
> +      system.activationScripts = mapAttrs' mkActivationScript jobs;
> +
> +      systemd.services =
> +        # A job named "foo" is mapped to systemd.services.borgbackup-foo
> +        mapAttrs' mkBackupService jobs
> +        # A repo named "foo" is mapped to systemd.services.borgbackup-repo-foo

And it should be borgbackup-job-foo above
