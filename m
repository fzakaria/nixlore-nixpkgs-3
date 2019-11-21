From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: allow writable api fs
Date: Thu, 21 Nov 2019 07:59:54 +0000
Message-ID: <73467.rc348938155@nixpkgs.nixlore.dev>
In-Reply-To: <73467.rc348614971@nixpkgs.nixlore.dev>
References: <73467@nixpkgs.nixlore.dev> <73467.rc348614971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73467#discussion_r348938155
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -799,6 +811,12 @@ in
>                  LOCAL_ADDRESS6=${cfg.localAddress6}
>                ''}
>              ''}
> +            ${optionalString (cfg.writableAPIVFS == true) ''
> +              SYSTEMD_NSPAWN_API_VFS_WRITABLE=1
> +            ''}
> +            ${optionalString (cfg.writableAPIVFS == "network") ''

No, as explained in the systemd [docs](https://systemd.io/ENVIRONMENT.html) mentioned in the PR description.
