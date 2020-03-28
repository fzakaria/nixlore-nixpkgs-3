From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.xfce: use 'XFCE' as the session name
Date: Sat, 28 Mar 2020 14:34:54 +0000
Message-ID: <83589.c605455514@nixpkgs.nixlore.dev>
In-Reply-To: <83589@nixpkgs.nixlore.dev>
References: <83589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83589#issuecomment-605455514
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With option 2 it is not necessary to force the name of the session displayed by the display manager to be the same needed for `XDG_CURRENT_DESKTOP` (which is standardized).

Option 2 would allow also to use more than one desktop name per session, which is allowed by the [standard](https://specifications.freedesktop.org/desktop-entry-spec/desktop-entry-spec-latest.html):

> If $XDG_CURRENT_DESKTOP is set then it contains a colon-separated list of strings. In order, each string is considered. If a matching entry is found in OnlyShowIn then the desktop file is shown. If an entry is found in NotShowIn then the desktop file is not shown. If none of the strings match then the default action is taken (as above). 

> $XDG_CURRENT_DESKTOP should have been set by the login manager, according to the value of the DesktopNames found in the session file. The entry in the session file has multiple values separated in the usual way: with a semicolon.

For instance, in Archlinux and Fedora there is `/usr/share/xsessions/gnome-classic.desktop` with the line `DesktopNames=GNOME-Classic;GNOME;`
