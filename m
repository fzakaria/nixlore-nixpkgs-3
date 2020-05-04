From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/hostapd: country selection, CRDA, logging
Date: Mon, 04 May 2020 22:21:21 +0000
Message-ID: <86712.rc419763593@nixpkgs.nixlore.dev>
In-Reply-To: <86712.patch.a55b736a655c@nixpkgs.nixlore.dev>
References: <86712@nixpkgs.nixlore.dev> <86712.patch.a55b736a655c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86712#discussion_r419763593
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -20,12 +20,13 @@ let
>      ssid=${cfg.ssid}
>      hw_mode=${cfg.hwMode}
>      channel=${toString cfg.channel}
> +    ${optionalString (cfg.countryCode != null) ''country_code=${cfg.countryCode}''}

If the country code is set we could also set `ieee80211d=1` to announce the country IE in beacons, which let's clients reconfigure their radio accordingly.

```
# Enable IEEE 802.11d. This advertises the country_code and the set of allowed
# channels and transmit power levels based on the regulatory limits. The
# country_code setting must be configured with the correct country for
# IEEE 802.11d functions.
# (default: 0 = disabled)
#ieee80211d=1
```
