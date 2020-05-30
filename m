From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypi-eeprom: Init at 2020-10-05
Date: Sat, 30 May 2020 03:30:41 +0000
Message-ID: <88825.rc432805913@nixpkgs.nixlore.dev>
In-Reply-To: <88825.patch.cdabe1007c89@nixpkgs.nixlore.dev>
References: <88825@nixpkgs.nixlore.dev> <88825.patch.cdabe1007c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88825#discussion_r432805913
X-GitHub-Login: cleverca22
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

it may help to omit `raspberrypi-tools`,  `vl805` and maybe `rpi-eeprom-update` when targeting x86, since the `rpi-eeprom-config` script still works on x86, and is useful to have there
