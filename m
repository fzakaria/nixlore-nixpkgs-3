From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: include systemd power management
Date: Sun, 17 Nov 2019 14:06:56 +0000
Message-ID: <73530.rc347138573@nixpkgs.nixlore.dev>
In-Reply-To: <73530.patch.9a269f555a64@nixpkgs.nixlore.dev>
References: <73530@nixpkgs.nixlore.dev> <73530.patch.9a269f555a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73530#discussion_r347138573
X-GitHub-Login: flokli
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

Reading through `man systemd-suspend.service`, I don't really get how this should work with `systemd-resume.service`, and wonder if `hybrid-sleep` and `suspend-then-hibernate` are missing.

Would it be possible to add this to `/usr/lib/systemd/system-sleep/`? I assume nvidia also doesn't support https://www.freedesktop.org/wiki/Software/systemd/inhibit/, do they?
