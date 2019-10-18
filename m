From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zerotierone: Sandbox the systemd service
Date: Fri, 18 Oct 2019 20:29:47 +0000
Message-ID: <64384.rc336664520@nixpkgs.nixlore.dev>
In-Reply-To: <64384.patch.19b714c4ef4a@nixpkgs.nixlore.dev>
References: <64384@nixpkgs.nixlore.dev> <64384.patch.19b714c4ef4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64384#discussion_r336664520
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
> @@ -39,20 +39,47 @@ in
> [...]
> +
> +        CapabilityBoundingSet = "CAP_NET_ADMIN CAP_NET_RAW";
> +        LockPersonality = true;
> +        NoNewPrivileges = true;
> +        PrivateTmp = true;
> +        ProtectControlGroups = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;

Please note that this implies `MountAPIVFS`, so you could just go with the default confinement mode of `full-apivfs` and remove these options.
