From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SANE: BJNP discovery is blocked by default firewall rules
Date: Sat, 19 Aug 2017 15:23:10 +0000
Message-ID: <28406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28406
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With the default firewall configuration, network discovery of Canon scanners does not work.

### Steps to reproduce

1. Have a Canon scanner in the local network.
2. Enable SANE (`hardware.sane.enable = true;`)
3. Run `scanimage -L`
4. Observe that the Canon scanner isn't listed.

## Technical details

Discovery of Canon scanners works via multicast. SANE sends BJNP discovery messages from all local addresses to `ff02::1`, UDP port 8612. Scanners receiving the message respond via unicast UDP.

Apparently, iptables does not see responses to multicast requests as related and blocks them. A possible solution would be to open UDP port 8612 in the firewall when enabling SANE.

* System: current NixOS unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28406
