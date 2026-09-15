From: "VykosMolt" <VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/supplicant: start LAN instances for wired interfaces
Date: Tue, 15 Sep 2026 08:17:04 +0000
Message-ID: <560660.c5677009728@nixpkgs.nixlore.dev>
In-Reply-To: <560660@nixpkgs.nixlore.dev>
References: <560660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560660#issuecomment-5677009728
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260915081704.6Dx2H06HTV2x9cE6eN6Z7XLZ9AEnnrPwVtHGkWt2nE0@z>

Yes — three things, and one of them is a gap in the module that your test surfaced. Thanks for actually running it.

**1. The rule never re-ran on your machine.** `ACTION=="add"` only fires when a device appears, and nothing replays it for an interface that is already up. `switch-to-configuration-ng`'s `main.rs` contains no reference to udev at all; `services/hardware/udev.nix` has no `udevadm trigger`, only `udevadm verify` at build time and a `restartTriggers` that restarts `systemd-udevd` — and restarting udevd does not replay uevents. The only `--action=add` for `net` comes from `systemd-udev-trigger.service`, which is `Before=sysinit.target`, i.e. boot only.

So the rule was installed and simply never evaluated against your existing NIC. To test it without rebooting:
```
udevadm trigger --action=add --subsystem-match=net --attr-match=type=1
```
**2. `driver` defaults to `nl80211,wext`**, both wireless. If your `networking.supplicant.LAN` does not set `driver = "wired"`, the instance starts and then exits, since that is `wpa_supplicant -Dnl80211,wext` against a wired interface. Worth checking `systemctl status supplicant-lan@<iface>` rather than only whether it is running.

**3. Your `wantedBy` override is inert — but so was the module's.** `nixos/lib/systemd-lib.nix` writes wantedBy entries literally (`mkdir -p $out/'${name2}.wants'`), so `sys-subsystem-net-devices-%i.device` becomes a directory with a literal `%i` in its name. `%i` is only expanded by `systemctl enable` on an instance, which NixOS never calls. The module was already emitting exactly that — `deps` is `[ "sys-subsystem-net-devices-%i.device" ]` for LAN and WLAN — plus a bare-template symlink in `multi-user.target.wants` that systemd cannot instantiate either. Both were dead, which is what the test in this PR asserts. `bindsTo` and `after` still receive `%i` correctly, because systemd expands it in the unit body rather than in a symlink name.

**What I changed as a result.** Point 1 applies to WLAN today exactly as much as to LAN, and once the dead `wantedBy` is gone udev is the only start path, so the first rebuild that enables either would wait for a reboot. Added a `supplicant-udev-trigger` oneshot that re-runs the rules for existing interfaces, with `restartTriggers` on the rules file so a rules change re-triggers it too. The test now stops the instance, restarts the trigger and waits for it to come back, which is the path a rebuild takes.

That is a pre-existing gap rather than one this PR introduces, so I am happy to drop that second commit if you would rather keep this change to the rule fix alone.
