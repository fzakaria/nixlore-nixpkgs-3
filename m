From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plugin "fancy" in Claws Mail is not working
Date: Wed, 09 Dec 2015 04:12:24 +0000
Message-ID: <10421.c163100725@nixpkgs.nixlore.dev>
In-Reply-To: <10421@nixpkgs.nixlore.dev>
References: <10421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10421#issuecomment-163100725
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When it displays raw text, do you at least see the toolbar that fancy adds to the bottom of the message pane, below the HTML source?  I'm not sure the problem is with Claws, since (on release-15.09) it seems to be loading webkitgtk successfully in its eyes when this happens.  I suspect something is missing from webkitgtk2 (cc maintainer @iyzsong).  For example maybe it's relying on XDG_DATA_DIRS instead of looking at shared_mime_info directly.  (AFAICT, the only difference between having shared_mime_info in my user profile and not is the directories it creates in ~/.nix-profile, since I'm not logging out and back in after installing it; and the only things shared_mime_info provides are a bin/ and a share/.)

I'll try poking at webkitgtk2, experimenting with it will take time though.  I've also got a lot of building to do to be able to check the current state of master, since the bash-4.3-42 patch hash changed :).
