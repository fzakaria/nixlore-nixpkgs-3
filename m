From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config request: put in useDHCP stuff in hardware-configuration.nix
Date: Fri, 03 Apr 2020 03:05:10 +0000
Message-ID: <73595.c608204048@nixpkgs.nixlore.dev>
In-Reply-To: <73595@nixpkgs.nixlore.dev>
References: <73595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73595#issuecomment-608204048
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>adding or removing a NIC means (1) running nixos-generate-config only to see it updates hardware-configuration.nix and not configuration.nix, then having to (2) manually copy over the entries.

>if we fix this issue, by moving the generated stuff into hardware-configuration.nix and use mkDefault

Yes, that would be a better workaround for #75515. Best would be to fix `networking.useDHCP` instead of deprecating it.

>When you put `networking.interfaces.enp0s31f6.useDHCP = true;` into hardware-configuration.nix, you can't change it to false

When `mkDefault` is used, my concern no longer applies.
