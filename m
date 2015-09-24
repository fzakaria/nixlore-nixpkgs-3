From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DHCP-less install: broken workaround documentation in 14.12
Date: Thu, 24 Sep 2015 09:38:28 +0000
Message-ID: <10034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10034
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem components:
- DHCP is sometimes unavailable
  - this is a premise, that is outside of our control
- manual network config is wiped out by `nixos-install`, because it somehow triggers network-manager
  - this is undesirable, per se -- why not be able to continue with manual network config?
  - a supposed workaround is documented in the NixOS manual (the very beginning of https://nixos.org/nixos/manual/sec-installation.html)
- the suggested workaround (which is `systemctl stop network-manager') _does not work_
  - network-manager continues running
  - something is broken about the networkmanager's systemd service handling in NixOS
- the working alternative is:

```
nmcli nm disable
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10034
