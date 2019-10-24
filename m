From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: facetimehd-firmware can't be built: url for osxupd10.11.5.dmg returns 404
Date: Thu, 24 Oct 2019 22:01:05 +0000
Message-ID: <71952.c546120868@nixpkgs.nixlore.dev>
In-Reply-To: <71952@nixpkgs.nixlore.dev>
References: <71952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71952#issuecomment-546120868
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really know why my system configuration for an XPS 13 is pulling this in, either:

```
$ nix why-depends /run/current-system /nix/store/0rvj1n7z3frpgzj110a9y70f5abwbvn3-facetimehd-firmware-1.43_4  | cat

/nix/store/k1avl4qhw4n3ilgdyrfcncpc8k3nawvq-nixos-system-xeep-20.03.git.git
╚═══activate: …h ]; then.  echo -n "/nix/store/p77cqwarnq8bifbrl17ri044q13n8bij-firmware/lib/firmware" > /sys/m…
    => /nix/store/p77cqwarnq8bifbrl17ri044q13n8bij-firmware
    ╚═══lib/firmware/facetimehd -> /nix/store/0rvj1n7z3frpgzj110a9y70f5abwbvn3-facetimehd-firmware-1.43_4/lib/firmware/facetimehd
        => /nix/store/0rvj1n7z3frpgzj110a9y70f5abwbvn3-facetimehd-firmware-1.43_4

```

EDIT: I had `enableAllFirmware` set in my system configuration, thus causing me to (fail to) build `facetimehd-firmware`.
