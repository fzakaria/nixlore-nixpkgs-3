From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Fri, 16 Mar 2018 16:40:38 +0000
Message-ID: <36927.rc175148664@nixpkgs.nixlore.dev>
In-Reply-To: <36927.rc175018210@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.rc175018210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r175148664
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,510 @@
> [...]
> +    if ! borg list; then
> +      borg init \
> +        --encryption ${cfg.encryption.mode} \
> +        ${cfg.extraInitArgs}
> +      ${cfg.postInit}
> +    fi
> +  '' + ''
> +    borg create \

So the NixOS option initialized $extraCreateArgs, and then the hook can prepend/append to it? Sounds good.
