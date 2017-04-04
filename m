From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luksroot: Wait for the header (device) to appear
Date: Tue, 04 Apr 2017 19:47:54 +0000
Message-ID: <24634.rc109759829@nixpkgs.nixlore.dev>
In-Reply-To: <24634.patch.a6420e13a2ed@nixpkgs.nixlore.dev>
References: <24634@nixpkgs.nixlore.dev> <24634.patch.a6420e13a2ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24634#discussion_r109759829
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -6,29 +6,38 @@ let
> [...]
> +                echo " - failure";
> +            fi
> +        fi
> +    }
> +
> +    # Wait for luksRoot (and optionally keyFile and/or header) to appear, e.g.
> +    # if on a USB drive.
> +    wait_target "device" ${device}

mhm, I hope this can be replaced with systemd-cryptsetup in future with proper udev auto-detection.
