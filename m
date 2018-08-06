From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pdns-recursor (api|dns).address is a string instead of a list
Date: Mon, 06 Aug 2018 15:40:11 +0000
Message-ID: <44557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44557
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When looking at the options defined in the [pdns-recursor module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/pdns-recursor.nix#L30), I noticed that dns.address and api.address are strings, whereas dns.allowFrom is a list.

So, in order to listen on multiple interfaces, a string like "1.1.1.1, 1.1.1.2, 1.1.1.3" would need to be specified, which is quite inelegant.

This is obviously a very minor bug, but fixing it requires some backwards compatibility and deprecation warning stuff, which I do not know how to implement, otherwise I would have just submitted a pull-request.

### Steps to reproduce
Deploy pdns-recursor, notice this inconsistency.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44557
