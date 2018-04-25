From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos lcdproc: module for lcdd/lcdproc
Date: Wed, 25 Apr 2018 06:19:57 +0000
Message-ID: <39137.rc183950731@nixpkgs.nixlore.dev>
In-Reply-To: <39137.patch.077811ebe37f@nixpkgs.nixlore.dev>
References: <39137@nixpkgs.nixlore.dev> <39137.patch.077811ebe37f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39137#discussion_r183950731
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lcd.nix b/nixos/modules/services/hardware/lcd.nix
> @@ -0,0 +1,163 @@
> [...]
> +        usbPermissions = mkOption {
> +          type = bool;
> +          default = false;
> +          description = ''
> +            Set group-write permissions on a USB device.
> +            </para>
> +            <para>
> +            A USB connected LCD panel will most likely require having its permissions modified for lcdd to write to it. Enabling this option sets group-write permissions on the device identified by <option>services.hardware.lcd.usbVid</option> and <option>services.hardware.lcd.usbPid</option>. In order to find the values, you can run the <command>lsusb</command> command. Example output:</para><para>

nitpick: Can you add line breaks here?
