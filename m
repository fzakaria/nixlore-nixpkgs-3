From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitmap fonts renamed with FreeType 2.7 update
Date: Mon, 27 Mar 2017 06:18:15 +0000
Message-ID: <24377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24377
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I use gohufont in many applications. On the latest unstable channel update Firefox, different gtk applications and slim stopped using gohu and display another truetype font instead.
However other programs like urxvt are not affected.

I'm bisecting to figure out what caused it but there are still ~8 steps to check.

### Steps to reproduce
For example try setting
```
displayManager.slim.theme = pkgs.fetchurl {
  url = "https://github.com/rnhmjoj/nix-slim/archive/0.3.0.tar.gz";
  sha256 = "0qhha3pggh444s5ba4kcgdxv6d2fmrc7cvvii44c779vinb5wis6";
};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24377
