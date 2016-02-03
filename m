From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Declarative configuration of initrd networking
Date: Wed, 03 Feb 2016 13:42:30 +0000
Message-ID: <12800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12800
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Followup of https://github.com/NixOS/nixpkgs/pull/12795. tl;dr: Configuration of initrd networking via NixOS options is a good idea, but there are several questions:

1) Do we still want to have `ip=`? There might be other people already using it, so we should be careful to not break their (remote!) setups.
2) We wouldn't be able to have 100% consistency because `networking` has too many things inside (firewall, WLAN, virtual interfaces -- to name a few) that we can't (and don't want) to bring inside initrd. So we need to somehow document what options are supported in initrd and what are not. One solution may be to have all supported settings duplicated in a distinct `boot.initrd.network` namespace, but it's not ideal.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12800
