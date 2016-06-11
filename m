From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start gdm with gnome 3.20
Date: Sat, 11 Jun 2016 22:23:48 +0000
Message-ID: <16063.c225397812@nixpkgs.nixlore.dev>
In-Reply-To: <16063@nixpkgs.nixlore.dev>
References: <16063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16063#issuecomment-225397812
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou sure. First of all I'm using the nixos tests because it's easier. Your problem is that gdm was black.
1. Modify slightly the nixos test by not autologging in, sleep 60 seconds after X is started and make a screenshot.
2. Realize the screenshot is indeed black.
3. gnome-session said it couldn't launch org.gnome.Shell app
4. Enable gdm debug
5. Realize gdm calls gnome-session by specifying a list of autostarting apps, including gnome shell (in particular org.gnome.Shell but didn't pay much attention to the name)
6. Put gnome-shell into XDG_DATA_DIRS of gdm, so it could find org.gnome.Shell.desktop
7. New screenshot has gnome shell, but it's the nomal desktop and not the login interface
8. Reading more through the debug I realized gdm has also its own applications for the autostart under share/gdm/greeter, including gnome-shell.desktop which calls gnome-shell --mode=gdm.
9. Rename gnome-shell.desktop to org.gnome.Shell.desktop, remove the XDG_DATA_DIRS hack added to gdm. Screenshot is fine. Commit.
