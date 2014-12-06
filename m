From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-option: stack overflow (likely due to infinite loop)
Date: Sat, 06 Dec 2014 12:48:46 +0000
Message-ID: <5243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5243
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!

I have added a custom theme for slim in my configuration.nix, like so:

```
 37     displayManager = {
 38       slim = {
 39         enable = true;
 40         theme = pkgs.fetchurl {
 41           url    = "https://github.com/jagajaga/nixos-slim-theme/archive/Final.tar.gz";
 42           sha256 = "4cab5987a7f1ad3cc463780d9f1ee3fbf43603105e6a6e538e4c2147bde3ee6b";
 43         };
 44       };
```

There are no problems downloading and adding the theme when I run `nixos-rebuild switch`. However, when I check the value with `nixos-option` there is a stack overflow error:

```
[rzetterberg@nixos:~]$ nixos-option services.xserver.displayManager.slim.theme
error: stack overflow (possible infinite recursion)
```

I'm using a fresh install of NixOS that I downloaded today.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5243
