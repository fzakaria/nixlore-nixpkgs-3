From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Sat, 17 Mar 2018 10:38:13 +0000
Message-ID: <36927.rc175254457@nixpkgs.nixlore.dev>
In-Reply-To: <36927.rc175253536@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.rc175253536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r175254457
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,531 @@
> [...]
> +      mode != "none" -> passCommand != null || passphrase != null;
> +    message =
> +      ''passCommand or passphrase have to be specified ''
> +      + ''because borgbackup.jobs.${name}.encryption != "none"'';
> +  };
> +
> +  mkRepoService = name: cfg:
> +    nameValuePair "borgbackup-repo-${name}" {

I'm wondering if I should just drop the repo service and use an activation script instead.
