From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system/boot/initrd-openvpn: New openvpn options for initrd
Date: Mon, 24 Jun 2019 14:52:54 +0000
Message-ID: <63165.rc296764152@nixpkgs.nixlore.dev>
In-Reply-To: <63165.rc296542572@nixpkgs.nixlore.dev>
References: <63165@nixpkgs.nixlore.dev> <63165.rc296542572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63165#discussion_r296764152
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-openvpn.nix b/nixos/modules/system/boot/initrd-openvpn.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +    # openvpn --version would exit with 1 instead of 0
> +    boot.initrd.extraUtilsCommandsTest = ''
> +      $out/bin/openvpn --show-gateway
> +    '';
> +
> +    boot.initrd.network.postCommands = ''
> +      openvpn /etc/openvpn/ovpn-initrd-cfg.ovpn &

I've only seen `systemd-udevd`, `libsystemd-shared-239.so` and `libsystemd.so.0` in the initramfs, and as `initrd-ssh.nix` uses the same approach to start `dropbear` ([see here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/initrd-ssh.nix#L122)), I assumed that this is the correct way of starting the client.
Additionally, this gives us the output of the client on the tty, which can make configuration/connection problems more obvious (even when e.g. restricting the shell to `/bin/cryptsetup-askpass`, what I guess most people do).

If this is wrong and an implementation using `systemd` is preferred, I'd change it.
