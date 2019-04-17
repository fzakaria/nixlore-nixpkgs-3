From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Wed, 17 Apr 2019 09:03:12 +0000
Message-ID: <58464.rc276144678@nixpkgs.nixlore.dev>
In-Reply-To: <58464.patch.f36ec610e603@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.patch.f36ec610e603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r276144678
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-init.nix b/nixos/modules/virtualisation/digital-ocean-init.nix
> @@ -0,0 +1,62 @@
> [...]
> +  };
> +
> +  config = {
> +    systemd.services.digital-ocean-init = {
> +      description = "Reconfigure the system from Digital Ocean uesrdata on startup";
> +      wantedBy = [ "multi-user.target" ];
> +      unitConfig = {
> +        After = [ "network-online.target" ];

Perhaps we could add a

`ConditionFileExists=!/etc/nixos/configuration.nix`

So that this only runs on first boot? Same as we do for SSH keys.

User data cannot be changed after droplet start anyway and otherwise user changes will get overriden during boot
