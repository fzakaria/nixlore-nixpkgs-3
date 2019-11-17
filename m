From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: include systemd power management
Date: Sun, 17 Nov 2019 21:57:39 +0000
Message-ID: <73530.rc347162279@nixpkgs.nixlore.dev>
In-Reply-To: <73530.rc347138573@nixpkgs.nixlore.dev>
References: <73530@nixpkgs.nixlore.dev> <73530.rc347138573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73530#discussion_r347162279
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -180,6 +189,25 @@ in
> [...]
> +        script = ''
> +          logger -t ${type} -s "nvidia-${type}.service"
> +          nvidia-sleep.sh "${type}"
> +        '';
> +
> +        requiredBy = [ "systemd-${type}.service" ];
> +      };
> +    in builtins.listToAttrs (map (t: nameValuePair "nvidia-${t}" (nvidiaService t)) ["hibernate" "resume" "suspend"]);

They have both the script located in `lib/systemd/system-sleep/nvidia` and the service. As for the service for resuming, I messed up the `before` and `requiredBy` attributes.
