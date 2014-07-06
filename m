From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd journal is no longer readable by users in "systemd-journal" group
Date: Sun, 06 Jul 2014 08:11:20 +0000
Message-ID: <2865.c48105721@nixpkgs.nixlore.dev>
In-Reply-To: <2865@nixpkgs.nixlore.dev>
References: <2865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2865#issuecomment-48105721
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system (and therefore also on yours most likely), the files under
`/var/log/journal` are owned by root:root.

Possibly helpful:
http://lists.freedesktop.org/archives/systemd-devel/2014-March/017833.html

Looks like we need to set the permissions ourselves.
