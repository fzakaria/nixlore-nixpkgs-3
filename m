From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OBS-Studio: Stage is transparent under Wayland (sway)
Date: Thu, 30 May 2019 06:28:33 +0000
Message-ID: <62244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62244
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using OBS-Studio with Wayland, the stage is transparent instead of visible. This makes using OBS highly impractical. It can be worked around by launching with `env QT_QPA_PLATFORM=xcb obs`

### Steps to reproduce

1. Make sure you're using Wayland. (It's possible this only repros under Sway.
2. Make sure `qt5.qtwayland` is available in your (system) environment.
3. Open OBS-Studio with the QT Wayland backend.
4. Observe the other windows or background shining through.

![output](https://user-images.githubusercontent.com/327028/58612966-30001700-8269-11e9-9094-48cb1ff627b8.png)

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62244
