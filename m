From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow access to /dev/net/tun inside containers
Date: Thu, 22 Sep 2016 05:09:59 +0000
Message-ID: <18822.rc79976681@nixpkgs.nixlore.dev>
In-Reply-To: <18822.rc79935347@nixpkgs.nixlore.dev>
References: <18822@nixpkgs.nixlore.dev> <18822.rc79935347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18822#discussion_r79976681
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -518,6 +518,7 @@ in
>          KillSignal = "WINCH";
>  
>          DevicePolicy = "closed";
> +        DeviceAllow = "/dev/net/tun rw";

I think preventing containers from accessing device files by default using a strict `DevicePolicy` (closed or strict) and explicitly whitelisting devices that are "safe" to use is a good choice here. Additional devices can be allowed in subsequent PRs, of course.

Personally, I'm not sure how safe it is to use FUSE in containers (but I don't see an obvious problem with it).
