From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ultrastar-creator/ultrastar-manager: wrapQtAppsHook
Date: Mon, 07 Oct 2019 22:42:44 +0000
Message-ID: <70673.r298451573@nixpkgs.nixlore.dev>
In-Reply-To: <70673@nixpkgs.nixlore.dev>
References: <70673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70673#pullrequestreview-298451573
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@Profpatsch If these are purely qt applications then they've already been packaged incorrectly if they fail at runtime.

A qt app should be called with `libsForQt5.callPackage` in `all-packages.nix` and use `mkDerivation` as opposed to `stdenv.mkDerivation`. And that's  the qt specific deriver which automatically adds `wrapQtAppsHook` to `nativeBuildInputs`. Hence if this was packaged correctly there would be no need for such a change.
