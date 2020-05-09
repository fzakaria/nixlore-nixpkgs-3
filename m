From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Sat, 09 May 2020 01:32:37 +0000
Message-ID: <84232.c626083979@nixpkgs.nixlore.dev>
In-Reply-To: <84232@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#issuecomment-626083979
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current progress with plasma: it appears the plasma brokenness when used with Qt 5.14 is because QML2_IMPORT_PATH isn't getting populated enough. For example, and most relevant to my day-to-day, Krunner doesn't run because it can't find the QML module for org.kde.milou.

> `infinite recursion encountered`

It appears milou currently depends on krunner, instead of the other way around...? Of course, because milou doesn't build, and I'm sure if I looked, the reasoning for the frameworks-applications-plasma split justifies this chain. Adding `milou` to plasma-workspace's buildInputs fixes this one in particular... I don't think it's reasonable to do this for everything just yet.

Sure enough, with what currently is nixos-unstable, the krunner wrapper does contain references to the milou derivation. Once you add your commit (93de786ea38ef6aebab56cd91705e30c8360a5d3), the new wrapper doesn't tell it how to find milou. Diff, after swapping nix store hashes with hash and qt versions with qtversion:
```diff
61,62d60
< export QT_PLUGIN_PATH='/nix/store/hash-milou-5.17.5/lib/qt-qtversion/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
< export QML2_IMPORT_PATH='/nix/store/hash-milou-5.17.5/lib/qt-qtversion/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
155d152
< export XDG_DATA_DIRS='/nix/store/hash-milou-5.17.5/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
```
(wrapper is identical between Qt5.12 and 5.14 if milou is explicitly added as a dependency)

Alltogether, after some digging, it seems the logic in wrap-qt-apps-hook and company isn't working for Qt 5.14, so that's where I'm looking right now. I'm also hoping if this works for krunner, it will work for Quassel too :D
