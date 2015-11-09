From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.mysql.package needs to be set, but does not appear in man configuration.nix
Date: Mon, 09 Nov 2015 11:03:37 +0000
Message-ID: <10917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10917
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you add

``` nix
services.mysql.enable = true;
```

then `nixos-rebuild switch` fails because `services.mysql.package` isn't defined. However, if you search `configuration.nix`, this option isn't even mentioned, which leaves users in the dark as to what they are meant to set this to.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10917
