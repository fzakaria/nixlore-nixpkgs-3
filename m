From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma-workspace: crashed plasmashell gets restarted without wrapper
Date: Wed, 15 Apr 2020 23:12:51 +0000
Message-ID: <80550.c614325039@nixpkgs.nixlore.dev>
In-Reply-To: <80550@nixpkgs.nixlore.dev>
References: <80550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80550#issuecomment-614325039
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cool, you found how it works! (sidenote; do you happen to know much about kde internals or did you go searching for this?)

Remaining knowledge from my KDE days + a few minutes of digging through the source code.

> I don't know enough to advocate for a specific solution in any direction, but does the wrapper need to be passed or can it just call it's executable name and use PATH?

It needs the full path to the wrapper executable, so we'd need to determine it before building it, then either do the change to the file on-the-fly during the build or build a proper patch out of this which is applied regularly and the path is passed as CMake option.
