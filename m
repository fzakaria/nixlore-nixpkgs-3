From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Sat, 18 Jul 2020 15:12:14 +0000
Message-ID: <75800.rc456798971@nixpkgs.nixlore.dev>
In-Reply-To: <75800.patch.70dac67e2763@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev> <75800.patch.70dac67e2763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#discussion_r456798971
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iwd/0001-agent-network_connect_psk-check-if-the-config-file-f.patch b/pkgs/os-specific/linux/iwd/0001-agent-network_connect_psk-check-if-the-config-file-f.patch
> @@ -0,0 +1,59 @@
> [...]
> + 					"Operation not supported");
> + }
> +
> ++struct l_dbus_message *dbus_error_file_is_a_nix_store_Path(struct l_dbus_message *msg, char *ssid)
> ++{
> ++	return l_dbus_message_new_error(msg, IWD_SERVICE ".NotSupportNixOS",
> ++					"Cannot update SSID %s as it's configured in a file that points to a store path! Please update your NixOS config accordingly!", ssid);
> ++}

This should probably be added to `dbus.h` to fix `-Wimplicit-function-declaration`.
