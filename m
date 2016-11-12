From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrading to 16.09, cannot log in with GNOME 3.
Date: Sat, 12 Nov 2016 11:07:00 +0000
Message-ID: <19269.c260115726@nixpkgs.nixlore.dev>
In-Reply-To: <19269@nixpkgs.nixlore.dev>
References: <19269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19269#issuecomment-260115726
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fixed it!  The problem was caused by `gnome-session-3.18.1.2` package that i had installed for the broken account (i do not even remember installing it or what it was for).  Upgrading NixOS from 16.03 to 16.09 upgraded `gnome-shell` from 3.18.3 to 3.20.3.  Apparently the version of `gnome-session` became incompatible.  It was enough to remove `gnome-session-3.18.1.2`.

Please feel free to close this issue if you do not consider it Nix related.
