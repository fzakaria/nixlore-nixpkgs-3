From: "VykosMolt" <VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/supplicant: start LAN instances for wired interfaces
Date: Thu, 10 Sep 2026 14:50:23 +0000
Message-ID: <560660.c5620624393@nixpkgs.nixlore.dev>
In-Reply-To: <560660@nixpkgs.nixlore.dev>
References: <560660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560660#issuecomment-5620624393
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260910145023.PtWishDvfUR2Hi5xHNKtBX2apSH_jCsHqy1j1Gl2SCE@z>

Thanks for testing it on real hardware — that is the part I could not do.

Your snippet is the same rule this PR installs, so if it did not fire I would like to find out why before this goes any further. Two things I would check first:

1. **The rule only runs on `ACTION=="add"`.** After a `nixos-rebuild switch` the interface's add event is long past, so nothing re-triggers it. Does it start after `udevadm trigger -c add -s net`, or after a reboot?
2. **Whether the interface matches all three conditions.** `udevadm test /sys/class/net/<iface> 2>&1 | grep -i supplicant` will say directly, and `cat /sys/class/net/<iface>/type` plus `ls -l /sys/class/net/<iface>/device` covers the other two.

For what it is worth, the PR carries a VM test (`nixos/tests/supplicant.nix`) with `networking.supplicant.LAN` on the wired driver. Against current master the bogus `supplicant-lan@multi-user` instance stalls boot for five minutes and `supplicant-lan@eth1.service` never starts; with the fix boot takes 17s and the eth1 instance is up in 0.07s. So the rule does work on a plain virtio NIC — I just cannot tell yet what is different about yours.

One note on the emulation: `wantedBy = lib.mkForce [ "sys-subsystem-net-devices-%i.device" ]` writes a `sys-subsystem-net-devices-%i.device.wants/` directory that systemd never reads. It is harmless, but it is not what starts the instance here either — udev's `SYSTEMD_WANTS` is. This PR drops that `wantedBy` entirely for `WLAN` and `LAN`.
