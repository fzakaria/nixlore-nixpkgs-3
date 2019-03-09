From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: allow `iwd` as Wi-Fi backend
Date: Sat, 09 Mar 2019 13:48:05 +0000
Message-ID: <51803.c471178538@nixpkgs.nixlore.dev>
In-Reply-To: <51803@nixpkgs.nixlore.dev>
References: <51803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51803#issuecomment-471178538
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commenting on the confusion about the assertion, but also on the introduced options:

From what I read, networkmanager needs, `iwd` service to be running when using iwd backend, and `wpa_supplicant` to be running when using `wpa_supplicant` backend.

Currently, in the NixOS module system, it's `networking.wireless.enable` triggering `wpa_supplicant` to be enabled, and `networking.wireless.iwd.enable` triggering `iwd` to be enabled.

This is a bit of a mess, as `iwd` and `wpa_supplicant` are mutually exclusive (at least per interface), but the NixOS configuration hierarchy doesn't really reflect that.

### Option 1
We might want to either rename the `networking.wireless` module to `networking.wpa_supplicant`, as it has a lot of `wpa_supplicant` specific configuration, and then have the networkmanager module enable either `networking.wpa_supplicant` or `networking.iwd`, depending on the selected backend.

### Option 2
I also thought about keeping `networking.wireless` as a generic way of describing wifi networks. (with `networking.wireless.enable` and `networking.wireless.backend` options).
This would imply moving most of the wpa_supplicant specific things from `networking.wireless` to `networking.wireless.wpa_supplicant`, and keeping parts of `networking.wireless.networks.<name>`, which will be read by either the iwd or wpa_supplicant module.

However, the [iwd config file format](https://wiki.archlinux.org/index.php/Iwd#Optional_configuration) doesn't seem to be that well documented, and there's a lot of `wpa_supplicant` specific code, so I don't really think we can properly add generic support for describing wifi networks.
