From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some applications are missing icons in gnome-shell activity and dock (not reproducible in a fresh account)
Date: Fri, 07 Sep 2018 07:37:06 +0000
Message-ID: <45935.c419351118@nixpkgs.nixlore.dev>
In-Reply-To: <45935@nixpkgs.nixlore.dev>
References: <45935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45935#issuecomment-419351118
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I observe that installing, upgrading, or reinstalling packages imperatively in user profile behaves rather strangely, and the effects are difficult to predict or reproduce.

For example, my icons disappeared after some command of the form `nix-env -i`.  Now i upgraded NixOS to 18.09 and did `nix-env -iA nixos.vlc`, but VLC icon did not appear.  Then i did `nix-env -u '*'`, which did not touch VLC, but its icon appeared. Then i noticed that network streaming in VLC did not work anymore. I did `nix-env -iA nixos.vlc` once again and it got fixed.

I do not know yet how to report this as an issue...
