From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update: easyjson, quicktemplate, statik, qtchan, vlang
Date: Thu, 22 Aug 2019 23:03:08 +0000
Message-ID: <67236.r278729109@nixpkgs.nixlore.dev>
In-Reply-To: <67236@nixpkgs.nixlore.dev>
References: <67236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67236#pullrequestreview-278729109
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`qtchan` is packaged improperly for a qt application, and needs updates for `wrapQtAppsHook`.

See the updated manual
* https://hydra.nixos.org/build/96804884/download/1/nixpkgs/manual.html#sec-language-qt

Migration looks like
* call the package with `libsForQt5.callPackage`
* don't reference the `qt` package set in the package
See https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-520915488
* use `mkDerivation` instead of `stdenv.mkDerivation`
* drop custom wrapper in `preFixup`

Note that using qt5's `mkDerivation` automatically includes `wrapQtAppsHook`.
