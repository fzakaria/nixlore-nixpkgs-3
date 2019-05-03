From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slow boot due to dhcpcd (tracking issue)
Date: Fri, 03 May 2019 23:47:10 +0000
Message-ID: <60900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60900
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

At boot, the login window must wait for /run/nologin to be removed (see pam_nologin(8)) .
This happens when systemd launches `systemd-user-sessions.service`, which removes `/run/nologin` when it is started, and creates it when it is stopped.

Under the default NixOS configuration, there is a significant delay in this process due to systemd waiting for `dhcpcd.service` to fork. The root cause is a gross hack in upstream systemd, which seeks to provide clean termination of inbound SSH sessions by ordering `systemd-user-sessions.service` after `network.target`:
https://github.com/systemd/systemd/pull/3078/commits/8c856804780681e135d98ca94d08afe247557770 fixes https://github.com/systemd/systemd/issues/2390
This was done so that at shutdown, systemd will kill the SSH sessions (by stopping `systemd-user-sessions.service`) _before_ bringing down the network.

The inevitable problem is that now, _local_ logins must wait at boot for `network.target`, which is silly. It wouldn't matter much, except that NixOS has `dhcpcd.service` configured to block `network.target` instead of just `network-online.target`: https://github.com/NixOS/nixpkgs/pull/44524
It appears that this issue has gone largely unnoticed because other distros either don't use dhcpcd, use it in background mode, ignore the /run/nologin mechanism (which appears to be something of a relic - I can't find much discussion about it), or have `dhcpcd.service` blocking only `network-online.target`, in which case login will be blocked only by a few service initializations that don't take very long.

#### Workarounds:
Ordered best to worst, in my opinion. Any of these should be OK for home use.
1. `systemd.services.systemd-user-sessions.enable = false;` (after rebuild do `rm /run/nologin`)
2. Use systemd-networkd instead:
`networking.dhcpcd.enable = false;`
`systemd.network.enable = true;`
`systemd.network.networks = {
  internet0 = {
    matchConfig = { Name = "<device>"; };
      networkConfig = { DHCP = "ipv4"; };
  };
};` (where `<device>` is `eth0` or whatever)
3. Make `dhcpcd` time out fast, and [unplug seatbelts](https://wiki.archlinux.org/index.php/Dhcpcd):
`networking.dhcpcd.extraConfig = "timeout 1\nnoarp\nnodelay";`
Seems to work when multiple interfaces are available. Man page says `If dhcpcd is working on a single interface then dhcpcd will exit when a timeout occurs.` I don't know what will happen in that case.
4. Make `dhcpcd` fork to background immediately
`systemd.services.dhcpcd.serviceConfig.ExecStart = pkgs.stdenv.lib.mkForce "@${pkgs.dhcpcd}/sbin/dhcpcd dhcpcd -b --quiet --config /nix/store/<...>-dhcpcd.conf";`
The nixos module doesn't export the generated conf path, so it has to be found manually (`ps ax | grep dhcp`) and kept updated. Or replace it with a separate one.
5. Disable pam_nologin.so (how?) - sounds like a Bad Idea
6. Not recommended: attempting to reconfigure the ordering. It "works", but renders `network.target` inactive, presumably due systemd barfing on a cyclic dependency.

#### Suggested solution for NixOS:

- Override the ordering dependency somehow

See also https://github.com/NixOS/nixpkgs/issues/50930, https://github.com/NixOS/nixpkgs/pull/58526

### Steps to reproduce
Boot a NixOS machine with networking and dhcp(cd) enabled, but no network connection available.

### Expected behavior
The machine should boot and present a login window just as quickly as with the network available.

### Actual behavior
User is presented with a black screen for up to 30 seconds before login window appears.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60900
