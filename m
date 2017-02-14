From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-settings-daemon is not on the PATH
Date: Tue, 14 Feb 2017 11:12:15 +0000
Message-ID: <21782.c279679148@nixpkgs.nixlore.dev>
In-Reply-To: <21782@nixpkgs.nixlore.dev>
References: <21782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21782#issuecomment-279679148
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl Can you confirm that "gnome3 + xmonad" works for you ? For me "gnome3 + i3" starts gnome3 with gnome-shell, and i3 seems to be superseded or even killed by gnome-shell. Also, gnome3 and i3 both define waitPID, so only gnome3 is waited for. the same occurs for xmodad (I just checked), so I guess you must log out using gnome-session-quit, right ?

All in all, I think our "xsession" script does not handle custom "[session-manager]+[window-mananger]" as well as it looks.
