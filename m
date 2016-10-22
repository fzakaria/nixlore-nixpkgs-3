From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Don't log network rejects to console on NixOS ISO
Date: Sat, 22 Oct 2016 09:14:38 +0000
Message-ID: <19764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19764
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm maintaining a server which was on net for several years before, having loaded NixOS ISO for that. It's very difficult to work with terminal because I get interrupted every several seconds with rejected scanning attempts -- I need to write every command several times hoping that this time no reject would come while I type it and verify that everything is correct. It therefore introduces possibilities for typos (because often you don't see the full line you typed) and general frustration (disclosure: my current main concern ~_^).

![rejects](https://cloud.githubusercontent.com/assets/1174810/19618369/74d825d6-9859-11e6-968c-8ea5f5496758.jpg)
### Steps to reproduce
1. Boot server from NixOS ISO;
2. Spam it with TCP connections on closed ports from outside;
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...) NixOS pre17.03 09e4b78

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19764
