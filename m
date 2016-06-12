From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome online accounts segfaults when adding my google account
Date: Sun, 12 Jun 2016 16:01:55 +0000
Message-ID: <15531.c225445238@nixpkgs.nixlore.dev>
In-Reply-To: <15531@nixpkgs.nixlore.dev>
References: <15531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15531#issuecomment-225445238
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, mixing nixos-unstable into a stable system via `packageOverrides` is a recipe for failure. Not least, because this won't update the nixos service files alongside the package.

But, since you said that starting the daemon from shell works, I'm rather confident that the fix to this lays within in the environment variables to one or more gnome packages, likely just `goa-daemon` itself.
