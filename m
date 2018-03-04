From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Sun, 04 Mar 2018 05:55:48 +0000
Message-ID: <36274.rc172038088@nixpkgs.nixlore.dev>
In-Reply-To: <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r172038088
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -595,36 +638,178 @@ sub multiLineList {
> [...]
> -  # Enable sound.
> +  # Enable sound output via ALSA.
>    # sound.enable = true;
> +
> +  # (Actually, not enabling this doesn't disable ALSA because ALSA is
> +  # the Linux kernel default. But you won't get access to ALSA tools
> +  # like alsamixer and your ALSA settings like volume won't get saved
> +  # and restored between reboots without enabling the above.)

This can be shortened:

```
This option will add alsatools to your system and make ALSA settings such as volumes persistent across reboots.
```
