From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Use qt5's mkDerivation in packages that otherwise crash
Date: Mon, 13 Apr 2020 22:22:39 +0000
Message-ID: <84673.r392479946@nixpkgs.nixlore.dev>
In-Reply-To: <84673@nixpkgs.nixlore.dev>
References: <84673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84673#pullrequestreview-392479946
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`bomi` does a conditional `wrapProgram` which will prevent it from being wrapped.
And that's because `wrapQtAppsHook` only wraps `ELF`, so it won't double wrap a script.

Other packages that have this problem are:
* `ipe`
* `awesomebump`
