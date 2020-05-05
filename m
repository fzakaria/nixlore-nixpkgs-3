From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/hostapd: country selection, CRDA, logging
Date: Tue, 05 May 2020 00:32:22 +0000
Message-ID: <86712.rc419805665@nixpkgs.nixlore.dev>
In-Reply-To: <86712.rc419763593@nixpkgs.nixlore.dev>
References: <86712@nixpkgs.nixlore.dev> <86712.rc419763593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86712#discussion_r419805665
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -20,12 +20,13 @@ let
>      ssid=${cfg.ssid}
>      hw_mode=${cfg.hwMode}
>      channel=${toString cfg.channel}
> +    ${optionalString (cfg.countryCode != null) ''country_code=${cfg.countryCode}''}

Added on extra commit
