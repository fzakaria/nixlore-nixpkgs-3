From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luksroot: Wait for the header (device) to appear
Date: Wed, 05 Apr 2017 08:19:14 +0000
Message-ID: <24634.rc109855066@nixpkgs.nixlore.dev>
In-Reply-To: <24634.rc109759829@nixpkgs.nixlore.dev>
References: <24634@nixpkgs.nixlore.dev> <24634.rc109759829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24634#discussion_r109855066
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

We have a `waitDevice()` in stage-1 using udev. Is this applicable here?
