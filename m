From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Unbound service improvements
Date: Thu, 15 Sep 2016 14:29:02 +0000
Message-ID: <18630.rc78976916@nixpkgs.nixlore.dev>
In-Reply-To: <18630.patch.22d6c97855b9@nixpkgs.nixlore.dev>
References: <18630@nixpkgs.nixlore.dev> <18630.patch.22d6c97855b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18630#discussion_r78976916
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -107,12 +116,16 @@ in
> [...]
>  
>        serviceConfig = {
>          ExecStart = "${pkgs.unbound}/bin/unbound -d -c ${stateDir}/unbound.conf";
>          ExecStopPost="${pkgs.utillinux}/bin/umount ${stateDir}/dev/random";
> +
> +        ProtectSystem = true;
> +        ProtectHome = true;
> +        PrivateDevices = true;

These are great!
