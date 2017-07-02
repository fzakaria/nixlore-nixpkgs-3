From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "i3: add `configFile` to enable cutom configuration locations"
Date: Sun, 02 Jul 2017 12:49:29 +0000
Message-ID: <27046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27046
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#26983

This was unneeded:

```
  services = {
    xserver = {
      windowManager.i3 = {
        enable = true;
        configFile = ./i3.config;
      };
```

Note, searching for i3 in the options shows this: https://nixos.org/nixos/options.html#i3

cc @Ma27 @bennofs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27046
base-commit: b084b93faa725ccbf86634965e443d1e667a066f
