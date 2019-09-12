From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyx: use qt5's mkDerivation
Date: Thu, 12 Sep 2019 16:17:50 +0000
Message-ID: <68592.c530899481@nixpkgs.nixlore.dev>
In-Reply-To: <68592@nixpkgs.nixlore.dev>
References: <68592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68592#issuecomment-530899481
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is if python's wrapping occurs first wrapQtAppsHook will silently stop wrapping because the executable at $out/bin will now be python's wrapper.

See 
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh#L85
