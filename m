From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: include systemd power management
Date: Sun, 17 Nov 2019 22:02:47 +0000
Message-ID: <73530.rc347162535@nixpkgs.nixlore.dev>
In-Reply-To: <73530.patch.9a269f555a64@nixpkgs.nixlore.dev>
References: <73530@nixpkgs.nixlore.dev> <73530.patch.9a269f555a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73530#discussion_r347162535
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -180,6 +189,33 @@ in
> [...]
> +        before = [ "systemd-${sleepState}.service" ];
> +        requiredBy = [ "systemd-${sleepState}.service" ];
> +      };
> +
> +      services = (builtins.listToAttrs (map (t: nameValuePair "nvidia-${t}" (nvidiaService t)) ["hibernate" "suspend"]))
> +        // {
> +          nvidia-resume = (baseNvidiaService "resume") // {
> +            before = [ "systemd-suspend.service" "systemd-hibernate.service" ];

Should be `after`.
