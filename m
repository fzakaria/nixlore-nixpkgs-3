From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pxe: init (WIP, do not merge)
Date: Mon, 18 May 2020 15:42:32 +0000
Message-ID: <83443.rc426720337@nixpkgs.nixlore.dev>
In-Reply-To: <83443.patch.f83561564454@nixpkgs.nixlore.dev>
References: <83443@nixpkgs.nixlore.dev> <83443.patch.f83561564454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83443#discussion_r426720337
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netboot.nix b/nixos/modules/services/networking/netboot.nix
> @@ -0,0 +1,29 @@
> [...]
> +        (pkgs.path + "/nixos/modules/installer/netboot/netboot-minimal.nix")
> +    ];
> +    ## Some useful options for setting up a new system
> +    services.mingetty.autologinUser = mkForce "root";
> +    # Enable sshd which gets disabled by netboot-minimal.nix
> +    systemd.services.sshd.wantedBy = mkOverride 0 [ "multi-user.target" ];
> +    # users.users.root.openssh.authorizedKeys.keys = [ ... ];
> +    # i18n.consoleKeyMap = "de";

This might be better in documentation.
