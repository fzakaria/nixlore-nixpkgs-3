From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config request: put in useDHCP stuff in hardware-configuration.nix
Date: Thu, 02 Apr 2020 09:04:13 +0000
Message-ID: <73595.c607718547@nixpkgs.nixlore.dev>
In-Reply-To: <73595@nixpkgs.nixlore.dev>
References: <73595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73595#issuecomment-607718547
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>i understand this issue as there shouldn't be system specific confic in configuration.nix but i think they do belong there.
>
> defaults should be in nixos module and not in hardware-configuration.nix

But the network names are hardware specific and cannot be shared between machines. nixos-generate-config literally inspects the current hardware. I really don't understand the benefit of having that in configuration.nix. I only see downsides:

* configuration.nix cannot be shared and by extension one cannot create a fully automatic NixOS installer (if you want to have DHCP enabled, thanks to https://github.com/NixOS/nixpkgs/issues/75515 being a thing).
* adding or removing a NIC means (1) running nixos-generate-config only to see it updates hardware-configuration.nix and not configuration.nix, then having to (2) manually copy over the entries.

I find deprecating `networking.useDHCP` a terribly bad idea, but at least if we fix _this_ issue, by moving the generated stuff into hardware-configuration.nix and use mkDefault, one can still share configuration.nix in NixOS 20.03+.
