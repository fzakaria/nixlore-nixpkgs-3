From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: include systemd power management
Date: Sun, 17 Nov 2019 14:01:10 +0000
Message-ID: <73530.rc347138264@nixpkgs.nixlore.dev>
In-Reply-To: <73530.patch.9a269f555a64@nixpkgs.nixlore.dev>
References: <73530@nixpkgs.nixlore.dev> <73530.patch.9a269f555a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73530#discussion_r347138264
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -180,6 +189,25 @@ in
>      environment.systemPackages = [ nvidia_x11.bin nvidia_x11.settings ]
>        ++ lib.filter (p: p != null) [ nvidia_x11.persistenced ];
>  
> +    systemd.services = let
> +      nvidiaService = type: {

I don't really think this should be called type, maybe `sleepState`, like in `systemd-suspend.service`?
