From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Sun, 26 Aug 2018 22:34:18 +0000
Message-ID: <39329.rc212841022@nixpkgs.nixlore.dev>
In-Reply-To: <39329.rc212840628@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev> <39329.rc212840628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#discussion_r212841022
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -266,6 +266,9 @@ in
>          change randomly across reboots; for instance, you may find
>          <literal>eth0</literal> and <literal>eth1</literal> flipping
>          unpredictably.
> +        For newer configurations with <literal>system.stateVersion >= 18.09</literal>,
> +        interfaces are renamed to predictable names in Stage 1 (initrd), and
> +        changing this option's value requires a reboot to take effect.

> Reading this, I initially thought that this was related to the previous sentence. 

It actually is related - in the current implementation, the option can be changed with `nixos-rebuild switch` without rebooting. But with this PR it will require a reboot.
