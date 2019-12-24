From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.wrapPython: fix makeWrapperArgs
Date: Tue, 24 Dec 2019 20:57:38 +0000
Message-ID: <76283.c568801591@nixpkgs.nixlore.dev>
In-Reply-To: <76283@nixpkgs.nixlore.dev>
References: <76283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76283#issuecomment-568801591
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I believe this works. But `${gappsWrapperArgs[@]}` at `preFixup` only has `GIO_EXTRA_MODULES` in it. I believe that's because `wrapGAppsHook` is only in `fixupOutputHooks` and we can't control the order? I think, because of how `wrapQtAppsHook` is, it will work correctly there.

So all the `gappsWrapperArgs+=` should be in `preFixupPhases`?
