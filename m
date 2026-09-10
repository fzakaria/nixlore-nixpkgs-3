From: "VykosMolt" <VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/supplicant: start LAN instances for wired interfaces
Date: Thu, 10 Sep 2026 14:50:31 +0000
Message-ID: <560660.rc3980349272@nixpkgs.nixlore.dev>
In-Reply-To: <560660.rc3978142545@nixpkgs.nixlore.dev>
References: <560660@nixpkgs.nixlore.dev> <560660.rc3978142545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560660#discussion_r3980349272
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260910145031.ypB03CfoMr4gNNergcU2_YDR8yBUyTz8IUeEnGSQmHI@z>

> diff --git a/nixos/modules/services/networking/supplicant.nix b/nixos/modules/services/networking/supplicant.nix
> @@ -271,7 +272,8 @@ in
>              ACTION=="add", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", TAG!="SUPPLICANT_ASSIGNED", TAG+="systemd", PROGRAM="/run/current-system/systemd/bin/systemd-escape -p %E{INTERFACE}", ENV{SYSTEMD_WANTS}+="supplicant-wlan@$result.service"
>            ''}
>            ${optionalString (hasAttr "LAN" cfg) ''
> -            ACTION=="add", SUBSYSTEM=="net", ENV{DEVTYPE}=="lan", TAG!="SUPPLICANT_ASSIGNED", TAG+="systemd", PROGRAM="/run/current-system/systemd/bin/systemd-escape -p %E{INTERFACE}", ENV{SYSTEMD_WANTS}+="supplicant-lan@$result.service"
> +            # Wired interfaces have no DEVTYPE; the device link excludes virtual ones.
> +            ACTION=="add", SUBSYSTEM=="net", ATTR{type}=="1", ENV{DEVTYPE}=="", TEST=="device", TAG!="SUPPLICANT_ASSIGNED", TAG+="systemd", PROGRAM="/run/current-system/systemd/bin/systemd-escape -p %E{INTERFACE}", ENV{SYSTEMD_WANTS}+="supplicant-lan@$result.service"

It is read, and it is set — both a few lines up, and both predate this PR.

The named-interface rules end with `TAG+="SUPPLICANT_ASSIGNED"` (line 266). The `WLAN` and `LAN` catch-all rules then match `TAG!="SUPPLICANT_ASSIGNED"`, so a device that already has an explicit `networking.supplicant."<iface>"` instance does not also get a catch-all one on top of it.

This diff only changes the device-matching half of the `LAN` line; the tag match came across unchanged from the `DEVTYPE=="lan"` version.
