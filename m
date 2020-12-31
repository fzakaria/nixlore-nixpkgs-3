From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: enrich systemd.nspawn.* options
Date: Thu, 31 Dec 2020 14:38:34 +0000
Message-ID: <74316.c752976293@nixpkgs.nixlore.dev>
In-Reply-To: <74316@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316#issuecomment-752976293
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp Indeed, I just checked again and `systemd.targets.machines.enable = true;` is not necessary.  However, there is another problem with the systemd integration of NixOS.  By specifying
```nix
{
  systemd.services."systemd-nspawn@archlinux".enable = true;
}
```
NixOS does *not* instantiate the `systemd-nspawn@.service` unit but instead creates a completely new unit named `systemd-nspawn@archlinux.service` which of course doesn't inherit anything from the uninstantiated unit.  So this way of enabling the container is clearly wrong.  To see this better, simply compare and contrast the output of `systemctl cat systemd-nspawn@archlinux.service` with `systemctl cat systemd-nspawn@.service` (or have a look at https://github.com/systemd/systemd/blob/master/units/systemd-nspawn%40.service.in).  This is quite problematic because now essential options for the proper working of the container are missing.

I've opened a new issue for that: https://github.com/NixOS/nixpkgs/issues/108054
