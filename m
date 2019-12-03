From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lxd: add productionSetup option
Date: Tue, 03 Dec 2019 16:19:38 +0000
Message-ID: <71978.rc353278811@nixpkgs.nixlore.dev>
In-Reply-To: <71978.patch.3aa72903ba1d@nixpkgs.nixlore.dev>
References: <71978@nixpkgs.nixlore.dev> <71978.patch.3aa72903ba1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71978#discussion_r353278811
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxd.nix b/nixos/modules/virtualisation/lxd.nix
> @@ -69,8 +81,9 @@ in
>          ExecStart = "@${pkgs.lxd.bin}/bin/lxd lxd --group lxd";
>          Type = "simple";
>          KillMode = "process"; # when stopping, leave the containers alone
> +        LimitMEMLOCK = mkIf cfg.productionSetup "infinity";
> +        LimitNOFILE = mkIf cfg.productionSetup "1048576";

I think these service settings should always be added (not only in production). The debian lxd packages seems to do that too https://github.com/lxc/lxd-pkg-ubuntu/blob/dpm-bionic/debian/lxd.service#L15.
