From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] WIP: bugzilla nixos module
Date: Sun, 17 Aug 2014 21:10:58 +0000
Message-ID: <3651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3651
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do not merge yet!

i got it working but needs "some" polishing.

TODO:
- [x] mod_perl
- [ ] extend apache nixos configuration with enablePerl option
- [ ] helper module for bugzilla like its done for mediawiki

Example:
```
   services.postgresql.enable = true;
   services.postgresql.package = pkgs.postgresql93;
   services.httpd.enable = true;
   services.httpd.extraSubservices = [
          { serviceType = "bugzilla"; }
   ];



```
[https://reviewable.io/review_button.png](https://reviewable.io/reviews/nixos/nixpkgs/3651)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3651
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
