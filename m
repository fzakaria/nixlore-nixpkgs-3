From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: 7.2.3 -> 8.0.2
Date: Sun, 28 Jul 2019 21:34:43 +0000
Message-ID: <65403.r267523529@nixpkgs.nixlore.dev>
In-Reply-To: <65403@nixpkgs.nixlore.dev>
References: <65403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65403#pullrequestreview-267523529
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested my personal setup with `dhcpcd` 8.0.1. In contrast to a traditional setup it doesn't set a default gateway and a default DNS server. Instead I use a local resolver and an always-on VPN and set routes to the VPN endpoint in an exit hook (see `dhcpcd-run-hooks(8)` for further reference). I just used this change for half a day and tested several scenarios including reboots and network changes and I didn't encounter any regressions. Also tested `nixos.tests.networking.scripted.privacy.x86_64-linux`, `nixos.tests.networking.scripted.dhcpSimple.x86_64-linux` and `nixos.tests.networking.scripted.macvlan.x86_64-linux`.

However it would be awesome to have some more people who could test this :)
