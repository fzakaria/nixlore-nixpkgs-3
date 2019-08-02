From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: use qt5's mkDerivation
Date: Fri, 02 Aug 2019 21:03:09 +0000
Message-ID: <65787.r270394610@nixpkgs.nixlore.dev>
In-Reply-To: <65787@nixpkgs.nixlore.dev>
References: <65787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65787#pullrequestreview-270394610
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This isn't packaged properly according to the qt documentation in nixpkgs
> https://hydra.nixos.org/build/96804884/download/1/nixpkgs/manual.html#sec-language-qt
> Import mkDerivation and Qt (such as qtbase modules directly. Do not import Qt package sets; the Qt versions of dependencies may not be coherent, causing build and runtime failures. 

It imports the qt package set `qt5` and doesn't reference  `qtbase` etc. directly.

Can you fix this @rawcode?
