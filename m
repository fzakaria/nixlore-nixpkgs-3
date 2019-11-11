From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Show that we have patches in version?
Date: Mon, 11 Nov 2019 19:16:54 +0000
Message-ID: <73228.c552576137@nixpkgs.nixlore.dev>
In-Reply-To: <73228@nixpkgs.nixlore.dev>
References: <73228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73228#issuecomment-552576137
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless you want to differentiate from the case when some dependencies get updated without changing the package itself, but I can't think of a reason to do that.  Note that adding patches isn't the only change that can happen in the expression, and even if package hasn't changed at all, some dependency (library) might have fixed security issues and thus you do want to "upgrade" that closure.  So far I can't really see any motivation to reflect any of this in package version or a similar field.

BTW, I prefer to use `--always` instead of `--leq`.  If "community" decided that downgrade is the best way, I don't see why override that decision _by default_.
