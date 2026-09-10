From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/supplicant: start LAN instances for wired interfaces
Date: Thu, 10 Sep 2026 10:34:28 +0000
Message-ID: <560660.rc3978142545@nixpkgs.nixlore.dev>
In-Reply-To: <560660.patch.b854cf37cd21@nixpkgs.nixlore.dev>
References: <560660@nixpkgs.nixlore.dev> <560660.patch.b854cf37cd21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560660#discussion_r3978142545
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260910103428.RYGZFPygWsBT9S46vmr0Xqi7aQM-sV_rUoe9hgfJjIM@z>

> diff --git a/nixos/modules/services/networking/supplicant.nix b/nixos/modules/services/networking/supplicant.nix
> @@ -271,7 +272,8 @@ in
>              ACTION=="add", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", TAG!="SUPPLICANT_ASSIGNED", TAG+="systemd", PROGRAM="/run/current-system/systemd/bin/systemd-escape -p %E{INTERFACE}", ENV{SYSTEMD_WANTS}+="supplicant-wlan@$result.service"
>            ''}
>            ${optionalString (hasAttr "LAN" cfg) ''
> -            ACTION=="add", SUBSYSTEM=="net", ENV{DEVTYPE}=="lan", TAG!="SUPPLICANT_ASSIGNED", TAG+="systemd", PROGRAM="/run/current-system/systemd/bin/systemd-escape -p %E{INTERFACE}", ENV{SYSTEMD_WANTS}+="supplicant-lan@$result.service"
> +            # Wired interfaces have no DEVTYPE; the device link excludes virtual ones.
> +            ACTION=="add", SUBSYSTEM=="net", ATTR{type}=="1", ENV{DEVTYPE}=="", TEST=="device", TAG!="SUPPLICANT_ASSIGNED", TAG+="systemd", PROGRAM="/run/current-system/systemd/bin/systemd-escape -p %E{INTERFACE}", ENV{SYSTEMD_WANTS}+="supplicant-lan@$result.service"

Why add the `SUPPLICANT_ASSIGNED` tag without also reading it somewhere?
