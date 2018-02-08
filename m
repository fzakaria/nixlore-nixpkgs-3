From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: Add QT_QPA_PLATFORM_PLUGIN_PATH
Date: Thu, 08 Feb 2018 11:53:17 +0000
Message-ID: <33146.c364089322@nixpkgs.nixlore.dev>
In-Reply-To: <33146@nixpkgs.nixlore.dev>
References: <33146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33146#issuecomment-364089322
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel check this out:


```
k@z1 ~ $ env |grep QT
QTWEBKIT_PLUGIN_PATH=/etc/per-user-pkgs/k/lib/mozilla/plugins/:/home/k/.nix-profile/lib/mozilla/plugins/:/nix/var/nix/profiles/default/lib/mozilla/plugins/:/run/current-system/sw/lib/mozilla/plugins/

QT_PLUGIN_PATH=/etc/per-user-pkgs/k/lib/qt4/plugins:/etc/per-user-pkgs/k/lib/kde4/plugins:/home/k/.nix-profile/lib/qt4/plugins:/home/k/.nix-profile/lib/kde4/plugins:/nix/var/nix/profiles/default/lib/qt4/plugins:/nix/var/nix/profiles/default/lib/kde4/plugins:/run/current-system/sw/lib/qt4/plugins:/run/current-system/sw/lib/kde4/plugins

k@z1 ~ $ nix-env -iA nixpkgs-unstable.electrum
installing ‘electrum-3.0.5’

k@z1 ~ $ electrum
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Reinstalling the application may fix this problem.
Aborted
```
