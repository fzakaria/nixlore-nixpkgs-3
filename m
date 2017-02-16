From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-init NixOS module: fix (I think) race condition with network
Date: Thu, 16 Feb 2017 15:14:50 +0000
Message-ID: <22869.rc101541254@nixpkgs.nixlore.dev>
In-Reply-To: <22869.rc101538703@nixpkgs.nixlore.dev>
References: <22869@nixpkgs.nixlore.dev> <22869.rc101538703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22869#discussion_r101541254
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
> @@ -43,7 +41,18 @@ let
> [...]
> +    wantedBy = [ "sshd.service" ];
> +    after = [ "network-online.target" ];
> +    requires = [ "network-online.target" ];
> + 
> +    restartIfChanged = false;
> +    unitConfig.X-StopOnRemoval = false;
> +
> +    serviceConfig.Type = "oneshot";

What does that buy? I think the main difference is whether `systemctl` shows that it's stopped or active? I can add it easily, I just don't understand it 😄
