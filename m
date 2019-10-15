From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arx-libertatis: 2019-02-16 -> 2019-07-22
Date: Tue, 15 Oct 2019 20:42:16 +0000
Message-ID: <67806.r302184741@nixpkgs.nixlore.dev>
In-Reply-To: <67806@nixpkgs.nixlore.dev>
References: <67806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67806#pullrequestreview-302184741
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We shouldn't make any references to `qt5`, and instead use `libsForQt5.callPackage` in `all-packages.nix` and use qt's specific deriver `mkDerivation`. See latest qt documentation.
We also don't need to add `wrapQtAppsHook` to `nativeBuildInputs` as the deriver adds it automatically.
