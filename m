From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Figure out why tests.gnome3-gdm are timing out
Date: Sun, 25 Mar 2018 18:40:41 +0000
Message-ID: <37642.c375993129@nixpkgs.nixlore.dev>
In-Reply-To: <37642@nixpkgs.nixlore.dev>
References: <37642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37642#issuecomment-375993129
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC the issue is with the Xauthority file not being where the test environment needs it, instead of being placed in the user's home folder it's under /run/user/$UID/gdm/Xauthority (exact path might be slightly different, can't remember exactly atm).

Because of that and the way gnome-terminal is being launched it fails to start, `xauth merge` fails as well causing those xwininfo errors.

I presume it doesn't affect normal user sessions as those would have XAUTHORITY environment variable set.

As an experiment I symlinked the file to /home/alice/.Xauthority as part of the test and that fixed it on my machine, but not sure what would be a proper fix for this.
