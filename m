From: "NatKarmios" <NatKarmios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: how to set priority (metric) of different network interfaces?
Date: Wed, 09 Jul 2025 15:46:08 +0000
Message-ID: <25278.c3053142171@nixpkgs.nixlore.dev>
In-Reply-To: <25278@nixpkgs.nixlore.dev>
References: <25278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25278#issuecomment-3053142171
X-GitHub-Login: NatKarmios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some extra context for people searching about this; if you use `networkmanager`, your `dhcpcd.extraConfig` is ignored by default.

I successfully set metrics via `networkmanager.settings`, like so:
```nix
# Prioritise WiFi connections over Bluetooth tethering
networking.networkmanager.settings = {
  connection-wifi = {
    match-device = "type:wifi";
    "ipv4.route-metric" = 100;
    "ipv6.route-metric" = 100;
  };

  connection-bluetooth = {
    match-device = "type:bt";
    "ipv4.route-metric" = 500;
    "ipv6.route-metric" = 500;
  };
};
```
