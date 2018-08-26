From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Sun, 26 Aug 2018 22:18:22 +0000
Message-ID: <39329.rc212840628@nixpkgs.nixlore.dev>
In-Reply-To: <39329.patch.381ba55bf0bd@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev> <39329.patch.381ba55bf0bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#discussion_r212840628
X-GitHub-Login: samueldr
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

> and changing this option's value requires a reboot to take effect.

Reading this, I initially thought that this was related to the previous sentence. It would be better to separate the sentences, as they share no relation.

> For ~~newer~~ configurations with `system.stateVersion >= 18.09`,
> interfaces are renamed to predictable names in Stage 1 (initrd).
> Changing this option's value requires a reboot to take effect.

Additionally, dropping the *newer* will keep the description *evergreen* and not feel weird in two years when 20.09 is being used, seeing 18.09 described as newer.
