From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow access to /dev/net/tun inside containers
Date: Thu, 22 Sep 2016 08:53:32 +0000
Message-ID: <18822.rc79998418@nixpkgs.nixlore.dev>
In-Reply-To: <18822.rc79935347@nixpkgs.nixlore.dev>
References: <18822@nixpkgs.nixlore.dev> <18822.rc79935347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18822#discussion_r79998418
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

I opened an [issue](https://github.com/NixOS/nixpkgs/issues/18838) regarding this, but I currently lack of a good idea, how this could be solved properly in future.
