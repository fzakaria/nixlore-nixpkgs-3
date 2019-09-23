From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Duplicated XDG_DATA_DIRS in Qt applications
Date: Mon, 23 Sep 2019 10:54:47 +0000
Message-ID: <69277.c534050123@nixpkgs.nixlore.dev>
In-Reply-To: <69277@nixpkgs.nixlore.dev>
References: <69277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69277#issuecomment-534050123
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The responsible setup hook [specifically checks](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh#L79) that it is not adding duplicate paths, so I don't understand why this happens.
