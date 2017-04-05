From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luksroot: Wait for the header (device) to appear
Date: Wed, 05 Apr 2017 18:34:53 +0000
Message-ID: <24634.rc109994592@nixpkgs.nixlore.dev>
In-Reply-To: <24634.rc109759829@nixpkgs.nixlore.dev>
References: <24634@nixpkgs.nixlore.dev> <24634.rc109759829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24634#discussion_r109994592
X-GitHub-Login: primeos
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

Short answer: Yes (if we modify some stuff in `stage-1-init.sh`)

Long answer: It's a bit more complicated... Currently the commands from `luksroot.nix` are executed before `waitDevice()` is declared, i.e. we should move the code to the top (which would probably make sense for all/most functions in there). Then I would suggest that we extend the function so that we can keep the current output and the amount of seconds to wait should probably be a parameter as well (better an optional parameter, if possible). And then we would need to think about the LVM stuff (we have `preLVMCommands` and `postDeviceCommands` (post LVM) - running `lvm vgchange -ay` as pre LVM command would destroy that separation).

I thought about using `waitDevice()` but decided against it for the above reasons. Imho this commit/PR already does what it's supposed to do (imho) and improves the current situation - I hope you don't mind if I merge it :smile:.

I agree that there are a lot of possible improvements for `stage-1-init.sh` but imho that should go into a separate commit/PR - actually I already thought about some (including using `waitDevice()`) but unfortunately that might have to wait for a while since I don't have enough time for that atm.
