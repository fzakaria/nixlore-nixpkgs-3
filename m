From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: use wrapQtAppsHook to fix execution
Date: Sun, 18 Aug 2019 21:44:55 +0000
Message-ID: <66796.c522358418@nixpkgs.nixlore.dev>
In-Reply-To: <66796@nixpkgs.nixlore.dev>
References: <66796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66796#issuecomment-522358418
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij How about calling `anki` with `libsForQt5.callPackage` instead of `python3Packages`?
You'd then have to use `python3Packages` directly in the expression, but you wouldn't have to use a passthru attribute in `pyqtwebengine`
