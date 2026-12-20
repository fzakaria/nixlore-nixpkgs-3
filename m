From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-coredump: add systemd-coredumpd
Date: Sun, 20 Dec 2026 00:35:00 +0000
Message-ID: <598220.c7877569120@nixpkgs.nixlore.dev>
In-Reply-To: <598220@nixpkgs.nixlore.dev>
References: <598220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598220#issuecomment-7877569120
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220003500.TFNm5Y8Yw9UpF9ta7RTc2G7j5AcK1xZkPsGr414nZFw@z>

i think this is broken
it needs to check for the kernel version to be high enough

my home server uses the default kernel `pkgs.linux` which is on version `6.18.68` so below `6.19` and this is what i got after rebuilding and rebooting https://corteximplant.com/@zitrone/117815670367900306 

temporary fix is:
```nix
{
  systemd.services.systemd-coredumpd.enable = false;
}
```
