From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin.dde-file-manager: init at 4.8.6.2
Date: Mon, 13 May 2019 19:48:53 +0000
Message-ID: <61366.r236860617@nixpkgs.nixlore.dev>
In-Reply-To: <61366@nixpkgs.nixlore.dev>
References: <61366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61366#pullrequestreview-236860617
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Crazy comments below, what follows is weird stuff I saw in the output.

1. `etc/xdg/autostart/dde-file-manager-xdg-autostart.desktop`
Weird custom autostart that invokes `bin/dde-xdg-user-dirs-update`.
That scripts `shebang` isn't right and probably needs to be wrapped
with `xdg-user-dirs`. (script isn't executable either)

2. `.pc` file has the `qtbase` prefix once again I guess?
