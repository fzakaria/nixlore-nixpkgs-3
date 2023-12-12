From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypi-eeprom: Init at 2020-10-05
Date: Tue, 12 Dec 2023 14:44:05 +0000
Message-ID: <88825.rc1424100448@nixpkgs.nixlore.dev>
In-Reply-To: <88825.rc432805913@nixpkgs.nixlore.dev>
References: <88825@nixpkgs.nixlore.dev> <88825.rc432805913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88825#discussion_r1424100448
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix b/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  fixupPhase = ''
> +    patchShebangs $out/bin
> +    wrapProgram $out/bin/rpi-eeprom-update \
> +      --set FIRMWARE_ROOT $out/share/rpi-eeprom \
> +      --set VCMAILBOX ${raspberrypi-tools}/bin/vcmailbox \
> +      --prefix PATH : "${lib.makeBinPath [ binutils-unwrapped findutils kmod pciutils raspberrypi-tools (placeholder "out") ]}"

How is `rpi-eeprom-config` useful on x86? What's the use-case?
