From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypiWirelessFirmware: 2018-05-30 -> 2018-08-20
Date: Fri, 02 Nov 2018 02:52:58 +0000
Message-ID: <49628.rc230257887@nixpkgs.nixlore.dev>
In-Reply-To: <49628.patch.62429fe41b3a@nixpkgs.nixlore.dev>
References: <49628@nixpkgs.nixlore.dev> <49628.patch.62429fe41b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49628#discussion_r230257887
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/raspberrypi-wireless/default.nix b/pkgs/os-specific/linux/firmware/raspberrypi-wireless/default.nix
> @@ -1,52 +1,49 @@
> [...]
> -    cp broadcom/*.hcd "$out/lib/firmware/brcm"
> +    cp bluez-firmware/broadcom/*.hcd "$out/lib/firmware/brcm"
>    '';
>  
>    outputHashMode = "recursive";
>    outputHashAlgo = "sha256";
> -  outputHash = "1gwzasl5w5nc0awqv3w2081ns63wd1yds0xh0dg95dc6brnqhhf8";
> +  outputHash = "1s5gb00v42s5izbaw8irs1fwvhh7z9wl07czc0nkw6p91871ivb7";

Does this really need to be a fixed-output derivation? There something else fetched other than the declared `srcs`, right?
