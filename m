From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 61: gnome-keyring-3.28.2: 1 advisory
Date: Thu, 07 Feb 2019 21:46:44 +0000
Message-ID: <55387.c461607693@nixpkgs.nixlore.dev>
In-Reply-To: <55387@nixpkgs.nixlore.dev>
References: <55387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55387#issuecomment-461607693
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actual upstream issue here: https://gitlab.gnome.org/GNOME/gnome-keyring/issues/5

Quoting this from the issue here also
> maybe gnome-keyring should listen for org.freedesktop.ScreenSaver.ActiveChanged and LockService() on its own ? Not a bad idea. or i guess settings-daemon could do it.  It's interesting that the linked document contradicts that.  Maybe shoot Stef a mail?

> anyway the main thrust of this bug report doesn't quite seem valid to me. programs running as the user can read the user's keyring.  That's not surprising at all.  What would be surprising and quite serious is if a user could read another users keyring.  The privilege boundary is at the user level, not the app level.  Implementing it at the app level is only feasible if the apps are sandboxed, and we're just now starting to get to place where apps can be sandboxed with flatpak etc.  until you have sandboxing, any app can take full control of the user session with ptrace or numerous other mechanisms, so this is really the best we can do right now.

So this currently isn't very actionable.
