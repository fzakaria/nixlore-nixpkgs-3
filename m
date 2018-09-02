From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/firewall: incorrect reverse path filter rules for macvlan interfaces
Date: Sun, 02 Sep 2018 11:08:21 +0000
Message-ID: <45944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45944
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`tests.networking.macvlan` fails sporadically with networkd and dhcpcd 6.11.5, and consistently after upgrading to dhcpcd 7.0.x, see #45912. This has blocked the dcpcd 7 update before.

Preliminary analysis: The generated firewall reverse path filtering rules for the macvlan interface on the client are incorrect, causing the test to fail. This can be reproduced 

- in about 30% of test runs with dhcpcd 6.11.5 and networkd, depending on what interface gets which address, see also  [hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.networking.networkd.macvlan.x86_64-linux)
- "never"  with dhcpcd 6.11.5 and scripted network, see [hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.networking.scripted.macvlan.x86_64-linux)
- "always" with dhcpcd 7.0.8 for both scripted and networkd

So it looks like a firewall-related issue that also depends on the interaction with dhcpcd. I'm not yet sure if this is a general bug in our firewall code, or just occurs in combination with our specific test setup. 

#45912 disables reverse path filtering in the macvlan test for now so we can go ahead with the dhcpcd update.

This is not a high priority issue because it has only been observed in a very specific setup, and there are workarounds (disable reverse path filter and/or setup firewall rules manually). 

### Steps to reproduce

Run `nixos.tests.networking.macvlan` with #45912 merged but reverse path filtering on the client enabled.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45944
