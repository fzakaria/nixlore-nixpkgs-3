From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] nixos: fix formatting of option examples
Date: Sat, 04 Jul 2015 08:37:05 +0000
Message-ID: <8630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8630
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A number of option examples in the Configuration Options section of the manual are badly formatted.
For instance, the [services.fail2ban.jails](https://nixos.org/nixos/manual/ch-options.html#opt-services.fail2ban.jails) option example looks like this (the image cuts off the full example):

![fail2ban-before](https://cloud.githubusercontent.com/assets/3696783/8507070/09ddefac-2287-11e5-918f-67f7f614a772.png)

I found eight other examples in the manual which are also badly formatted:
- [networking.vpnc.services](https://nixos.org/nixos/manual/ch-options.html#opt-networking.vpnc.services)
- [environment.freetds](https://nixos.org/nixos/manual/ch-options.html#opt-environment.freetds)
- [security.pki.certificates](https://nixos.org/nixos/manual/ch-options.html#opt-security.pki.certificates)
- [services.nsd.zones](https://nixos.org/nixos/manual/ch-options.html#opt-services.nsd.zones)
- [services.phpfpm.poolConfigs](https://nixos.org/nixos/manual/ch-options.html#opt-services.phpfpm.poolConfigs)
- [services.zope2.instances](https://nixos.org/nixos/manual/ch-options.html#opt-services.zope2.instances)
- [services.xserver.inputClassSections](https://nixos.org/nixos/manual/ch-options.html#opt-services.xserver.inputClassSections)
- [system.activationScripts](https://nixos.org/nixos/manual/ch-options.html#opt-system.activationScripts)

These commits use the `literalExample` function to properly format the examples like so:

![fail2ban-after](https://cloud.githubusercontent.com/assets/3696783/8507068/02de3374-2287-11e5-9de2-16e3c1965cbd.png)

The manual has been built on master and checked.

I thought it would be cleaner to make a separate commit for each module, but I can squash the commits into one if you would prefer.

Cheers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8630
base-commit: a8b44c74d351a60c7b6c7e30d8b62b85aaa00f94
