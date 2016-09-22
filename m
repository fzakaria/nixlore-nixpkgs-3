From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow access to /dev/net/tun inside containers
Date: Thu, 22 Sep 2016 08:16:45 +0000
Message-ID: <18822.rc79992941@nixpkgs.nixlore.dev>
In-Reply-To: <18822.rc79935347@nixpkgs.nixlore.dev>
References: <18822@nixpkgs.nixlore.dev> <18822.rc79935347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18822#discussion_r79992941
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -518,6 +518,7 @@ in
>          KillSignal = "WINCH";
>  
>          DevicePolicy = "closed";
> +        DeviceAllow = "/dev/net/tun rw";

argh, this is really an issue in nix's generating of systemd units, which I encountered multiple times already.
