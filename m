From: "johnalotoski" <johnalotoski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE help pages broken
Date: Thu, 04 Oct 2018 02:38:29 +0000
Message-ID: <23201.c426866406@nixpkgs.nixlore.dev>
In-Reply-To: <23201@nixpkgs.nixlore.dev>
References: <23201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23201#issuecomment-426866406
X-GitHub-Login: johnalotoski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the ideas.  I found the file the OP mentioned above, and there is nothing obviously strange about it.  I also receive the same or similar errors for a large number of other docbook files in khelpcenter, not just for Dolphin.  If I run khelpcenter from the command line and try clicking one of the broken help files (okular in the example below), the output on the command line shows:

`org.kde.khelpcenter: could not start process ("--stylesheet", "/run/current-system/sw/share/khelpcenter/table-of-contents.xslt", "--output", "/home/user1/.cache/khelpcenter/help/__en__okular__index.docbook", "/home/user1/.nix-profile/share/doc/HTML/en//okular/index.docbook")`

and xsession logging observed with ksystemlog shows:

`I/O warning: failed to load external entity ""`
`error`
`xsltParseStylsheetFile : cannot parse`

I don't see any obvious permissions problems at the paths involved.  I'll poke around a little more as I have time.  Perhaps there is a missing kde nix package that is needed.  I didn't install all kde packages with this installation, but only those with seemed to be needed to support the apps I wanted.  My nix user config is here: [https://github.com/johnalotoski/nixos-user/blob/master/config.nix](https://github.com/johnalotoski/nixos-user/blob/master/config.nix)

A similar (but quite old) bug is seen at Redhat bugzilla and was root caused to a missing library; I'm trying to figure out if that has any relevance here: [https://bugzilla.redhat.com/show_bug.cgi?id=446435](https://bugzilla.redhat.com/show_bug.cgi?id=446435)

John
