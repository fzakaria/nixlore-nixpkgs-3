From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Fix standalone gcc
Date: Wed, 09 Aug 2017 01:12:09 +0000
Message-ID: <28021.c321124223@nixpkgs.nixlore.dev>
In-Reply-To: <28021@nixpkgs.nixlore.dev>
References: <28021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28021#issuecomment-321124223
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently (at least when `qt5.qttools` is already built) `nix-shell '<nixpkgs>' -A qt5.qttools` fails with `mkdir: cannot create directory ‘/nix/store/…-qttools-…/bin’: Read-only file system` [here](https://github.com/NixOS/nixpkgs/blob/b48ffa33/pkgs/development/libraries/qt-5/qtbase-setup-hook.sh#L126). If this could be fixed by not using `/nix/store` for temporary files (deleted [here](https://github.com/NixOS/nixpkgs/blob/b48ffa332bb9814a04a766072f25e08c3f5abe44/pkgs/development/libraries/qt-5/qtbase-setup-hook.sh#L64)), this will also fix building `qjackctl`.

Nevertheless, should I revert the aforementioned change (https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-318161946), or shall we fulfill its assumption that used libraries are not deleted from /nix/store, or both?
