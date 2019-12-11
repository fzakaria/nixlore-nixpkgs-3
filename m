From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Undeprecate networking.useDHCP
Date: Wed, 11 Dec 2019 16:01:55 +0000
Message-ID: <75515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75515
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Using `networking.useDHCP` is deprecated since e862dd637350ddd1812a6c1fb5811c6464e74ff5.

But:

1. Why is networking.useDHCP discouraged/deprecated?
2. Why does using networkd mean we can no longer have a global default for whether or not to use DHCP?

It seems like a step back to me, having to list machine specific network interfaces in configuration.nix 
instead of being able to say "use DHCP (or not) for any interface you see". Also ref. https://github.com/NixOS/nixpkgs/issues/73595.

I think/hope `networking.useDHCP = true` can be mapped to networkd with something like this (untested):

```
# /etc/systemd/network/10-nixos-dhcp.network
[Match]
Name=*

[Network]
DHCP=yes
```

CC @globin.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75515
