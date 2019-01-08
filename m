From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/earlyoom: add notificationsCommand option
Date: Tue, 08 Jan 2019 15:08:13 +0000
Message-ID: <53444.rc246029866@nixpkgs.nixlore.dev>
In-Reply-To: <53444.patch.5798d12842e7@nixpkgs.nixlore.dev>
References: <53444@nixpkgs.nixlore.dev> <53444.patch.5798d12842e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53444#discussion_r246029866
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
> @@ -63,6 +63,16 @@ in
> [...]
> +
> +      notificationsCommand = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        example = "sudo -u example_user DISPLAY=:0 DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus notify-send";
> +        description = ''
> +          Command used to send notifications.
> +          See https://github.com/rfjakob/earlyoom#notifications for details.

Oh one more thing, you need to wrap the link in `<link xlink:href="https://..."/>` to make it show up correctly in the rendered docs.
