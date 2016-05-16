From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt libraries shouldn't end up in system-path
Date: Mon, 16 May 2016 13:53:48 +0000
Message-ID: <15498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15498
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In commit 9ea3e371df617725eab1a8beacc05bd5eefdca6f, the setup-hook for `qtbase` adds itself to `propagated-user-env-packages`. Normally this isn't a big problem and just cluttering up the system path, but if there are mixed versions of the Qt libraries, things can get pretty nasty when stuff is loaded at runtime.

And that's what happens if you add a random Qt 5.5 program into `environment.systemPackages` with KDE 5 enabled:

``` sh-session
$ nix-store -qR /run/current-system/sw | grep qtbase
/nix/store/kfj94grdfkyn1ryd8kj7vdx470sbp1kb-qtbase-5.6.0
/nix/store/ndhbfkanyg46y8phw9jv93cwg1fm7ryr-qtbase-5.6.0-dev
/nix/store/bx34kkw8yjkh70515hy0wximjvx2dh00-qtbase-5.5.1
/nix/store/yrxzmr1ck2c17znq0knddgllznzq8d10-qtbase-5.5.1-dev
```

In theory, this shouldn't be a problem, but it turns out that KDE won't start with this, because it's trying to load the libraries at runtime from the system path.

This is what happens during KDE startup (reindented to save horizontal space):

```
/nix/store/9mpqvbgg7slw3hal78ryrp80xhq8kd8k-plasma-workspace-5.6.4/bin/ksplashqml:
  symbol lookup error: /nix/store/bx34kkw8yjkh70515hy0wximjvx2dh00-qtbase-5.5.1/lib/libQt5XcbQpa.so.5:
    undefined symbol: _ZN22QWindowSystemInterface19registerTouchDeviceEP12QTouchDevice
```

The `plasma-workspace` package only lists `qtbase-5.6` in its dependencies and the `ksplashqml` binary is only linked against `qtbase-5.6` as well:

``` sh-session
$ nix-store -qR /nix/store/9mpqvbgg7slw3hal78ryrp80xhq8kd8k-plasma-workspace-5.6.4 | grep qtbase
/nix/store/kfj94grdfkyn1ryd8kj7vdx470sbp1kb-qtbase-5.6.0
/nix/store/ndhbfkanyg46y8phw9jv93cwg1fm7ryr-qtbase-5.6.0-dev
```

So adding _any_ Qt 5.5 program to `environment.systemPackages` with current KDE 5 will break KDE as of 903582798636ac406dbe7b82c502d59fba7b4293.

I guess we could at least mitigate this by only propagating the plugin stuff into `systemPackages` (but even that could end up having mixed Qt versions), but I'm neither using KDE nor do I know details about it.

Cc: @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15498
