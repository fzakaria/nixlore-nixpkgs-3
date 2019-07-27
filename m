From: "xvello" <xvello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluedevil: make bluez-qt a propagatedBuildInputs
Date: Sat, 27 Jul 2019 09:00:09 +0000
Message-ID: <65440.c515668513@nixpkgs.nixlore.dev>
In-Reply-To: <65440@nixpkgs.nixlore.dev>
References: <65440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65440#issuecomment-515668513
X-GitHub-Login: xvello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @ttuegel for the fast review. Unfortunately, it seems my investigation was wrong, can you help me understand what's up here?

## Rebuiding with `nixos-rebuild -I nixpkgs=/home/xavier/git/nixpkgs/ switch` on master

nix-store --query --references /nix/store/cpwm80gr1jgb0dxnwczqmmvak42amzbr-bluedevil-5.15.5|grep blue
/nix/store/k7rg6msl9sqxm1cp9jfbi3yd4912wjbd-bluez-qt-5.58.0
/nix/store/k88rfq08byn4mvj4bx0rc15dqkbj8c81-bluez-qt-5.58.0-bin
/nix/store/cpwm80gr1jgb0dxnwczqmmvak42amzbr-bluedevil-5.15.5

Bluetooth KCMs work OK, plasmoid shows:

> Error loading QML file: file:///nix/store/cpwm80gr1jgb0dxnwczqmmvak42amzbr-bluedevil-5.15.5/share/plasma/plasmoids/org.kde.plasma.bluetooth/contents/ui/BluetoothApplet.qml:24:1: module "org.kde.bluezqt" is not installed

## Rebuidling on my branch

nix-store --query --references /nix/store/z841232bp8j8dfcsczkrzkwpsjwzn5ri-bluedevil-5.15.5 | grep blue
/nix/store/k7rg6msl9sqxm1cp9jfbi3yd4912wjbd-bluez-qt-5.58.0
/nix/store/k88rfq08byn4mvj4bx0rc15dqkbj8c81-bluez-qt-5.58.0-bin
/nix/store/4fj0vkx838b96jw46328n4cckggd5xyb-bluez-qt-5.58.0-dev
/nix/store/z841232bp8j8dfcsczkrzkwpsjwzn5ri-bluedevil-5.15.5

Same result:

> Error loading QML file: file:///nix/store/z841232bp8j8dfcsczkrzkwpsjwzn5ri-bluedevil-5.15.5/share/plasma/plasmoids/org.kde.plasma.bluetooth/contents/ui/BluetoothApplet.qml:24:1: module "org.kde.bluezqt" is not installed

## Adding `libsForQt5.bluez-qt` to `systemPackages` (either master or branch)

All works OK

Do you know if adding bluez-qt as a system package changes how its plugin is registered? Even with explicit install, `bluez` does not appear in `$QT_PLUGIN_PATH`.
