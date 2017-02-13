From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lsb_release useless on NixOS
Date: Mon, 13 Feb 2017 01:56:25 +0000
Message-ID: <22729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22729
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have the `lsb-release` package in nixpkgs, but if you run it on NixOS, you get:

```
LSB Version:	n/a
Distributor ID:	n/a
Description:	(none)
Release:	n/a
Codename:	n/a
```

It seems like we need a file in `/etc/lsb_release` for the tool to find. My inclination would be to make a NixOS module that just injects sensible values into that file and to include it unconditionally. Am I missing anything obvious there?

Edit: or we could patch it somehow to just read `/etc/os-release`, which seems like a better path forward, but less standard.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22729
