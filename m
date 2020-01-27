From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: breeze icons missing in digikam, qt5ct
Date: Mon, 27 Jan 2020 14:48:25 +0000
Message-ID: <78225.c578783620@nixpkgs.nixlore.dev>
In-Reply-To: <78225@nixpkgs.nixlore.dev>
References: <78225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78225#issuecomment-578783620
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qt5ct` should look in each entry of `XDG_DATA_DIRS` for icon themes. Does your `XDG_DATA_DIRS` include `$HOME/.nix-profile/share`? That is where icon themes installed with `nix-env` will go. If that entry is not present in `XDG_DATA_DIRS`, then I think your shell is probably not configured correctly. If that entry _is_ present, then there is probably a bug in `qt5ct` if it isn't respecting that variable.
