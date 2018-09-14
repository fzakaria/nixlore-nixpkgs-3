From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish: Could not set up terminal
Date: Fri, 14 Sep 2018 19:25:12 +0000
Message-ID: <36146.c421460165@nixpkgs.nixlore.dev>
In-Reply-To: <36146@nixpkgs.nixlore.dev>
References: <36146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36146#issuecomment-421460165
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand this issue, it appears because fish initializes the terminal first, then loads init scripts with TERMINFO* env vars before initializing the terminal. Note that this warning is inconsequential, and that your terminal is fully functional. Otherwise you would see the warning twice, and your terminal would be partially broken.

As before, you can fix this issue by symlinking ~/.terminfo to `.nix-profile/share/terminfo` if `rxvt_unicode.terminfo` is installed for your user, and to `/etc/terminfo` if it is installed globally.

It so appears that /etc/terminfo is not in the default lookup path of termcap... I should investigate that, or maybe just read my previous comments about that in https://github.com/NixOS/nixpkgs/issues/19785.
