From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] systemd: 239 -> 242
Date: Tue, 14 May 2019 21:52:13 +0000
Message-ID: <61321.c492423742@nixpkgs.nixlore.dev>
In-Reply-To: <61321@nixpkgs.nixlore.dev>
References: <61321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61321#issuecomment-492423742
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent a bit of time on the systemd-timesyncd issue.

Removing the old symlink `/var/lib/systemd/timesync` fixed it for me
locally. It pointed to `../private/systemd/timesync`
(`/var/lib/private/systemd/timesync`) since the unit was previously
running with `DyanmicUser=1`.

The issue here seems to be that even though the permissions were okay
timesyncd doesn't follow symlinks (anymore?) and thus fails to access
the path that was symlinked.

Upon the next start the directory (/var/lib/systemd/timesync) was
created.  That is definitly not a fix that I'd like to ship to users.

Looking at the changes bit more lead me to the upstream commit 162e0b7
[0] where dynamic users was removed from systemd-timesyncd. Following
that to the related PR 10117 [1] referrenced downstream issues from
Debian and Fedora. The Debian issue seems to be about some confusion
regarding "unknown users" from DBus. Following the Debian issue led to
the bug 9503 [3] where a lengthy discussion and a commit that we've been
shipping in v239 [4]. So I didn't chase that route further.

Looking at how Fedora dealt with the issue brought me to their package
spec [5] file. They check if `/var/lib/systemd/timesync` is a symlink
and in that case they remove it and move the data from
`/var/lib/private/systemd/timesync` to `/var/lib/systemd/timesync`.

At this point I think it might be a safe way to do that in an automated
fashion when switching to a new generation - before starting
systemd-timesyncd.

Any thoughts?


/cc @flokli @petabyteboy

[0] https://github.com/systemd/systemd/commit/162e0b75f9c9f698f94c228c2f9148120f03e9a2
[1] https://github.com/systemd/systemd/pull/10117
[3] https://github.com/systemd/systemd/issues/9503
[4] https://github.com/NixOS/systemd/commit/b179909d5af5318ec2b4270f1acbbc65d033d113
[5] https://src.fedoraproject.org/rpms/systemd/blob/b9896dc2cebc3c4cfda0a6c355183f645e372765/f/systemd.spec#_606
