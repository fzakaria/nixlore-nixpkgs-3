From: "reardencode" <reardencode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Ntp default restrictions
Date: Tue, 27 Nov 2018 13:27:00 +0000
Message-ID: <50762.rc236661136@nixpkgs.nixlore.dev>
In-Reply-To: <50762.rc235513914@nixpkgs.nixlore.dev>
References: <50762@nixpkgs.nixlore.dev> <50762.rc235513914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50762#discussion_r236661136
X-GitHub-Login: reardencode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntpd.nix b/nixos/modules/services/networking/ntpd.nix
> @@ -40,16 +40,21 @@ in
>        enable = mkOption {
>          default = false;
>          description = ''
> -          Whether to synchronise your machine's time using the NTP
> -          protocol.
> +          Whether to synchronise your machine's time using ntpd.
> +
> +          Disables systemd.timesyncd if enabled.

The reason I changed it is that the other time sync options (systemd-timesyncd, and chrony) also use the NTP protocol, but only (IIUC) ntpd can operate as a member of the NTP network, the others are client-only systems.
