From: "KizzyCode" <KizzyCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Undeprecate networking.useDHCP
Date: Wed, 02 Feb 2022 19:59:59 +0000
Message-ID: <75515.c1028307741@nixpkgs.nixlore.dev>
In-Reply-To: <75515@nixpkgs.nixlore.dev>
References: <75515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75515#issuecomment-1028307741
X-GitHub-Login: KizzyCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two problems for me with deprecating (and subsequently removing) `networking.useDHCP`:

- `networkd` does not work within `initrd` which is required for remote unlocking of LUKS/ZFS (at least I was unable to make it work using the builtin options 😅)
- I've had bad experiences with DHCP-auto-configuration for newly added network interfaces (e.g. if you have a headless server and replace the network card).

IMO there is no full replacement for `networking.useDHCP` yet, therefore I also disagree with it's deprecation (even if I understand most of the reasons).
Maybe as a compromise: Set the default value for `networking.useDHCP` to `false` and add a warning about oddments and quirks, especially when used with `networkd`?

> Specifically, I think the networking configuration should rather be a conscious decision by the user.

Well I see the point but I don't fully agree – the basic idea behind DHCP is zero-config, so it should be possible to fully opt-in to auto-configuration for all physical interfaces. Then, if I add a new ethernet-card/WiFi-dongle, it should have full auto-configuration (even within `initrd` if networking is enabled there). And if I remove/unplug the interfaces, they should be "deconfigured" automatically.

AFAIK this does not yet work reliably with `networkd` (see all the complaints about USB-ethernet or WiFi dongles not connecting out-of-box or unplugged dongles blocking network-dependent services on boot).
