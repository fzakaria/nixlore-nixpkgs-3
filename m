From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Thu, 01 May 2014 14:22:45 +0000
Message-ID: <2447.c41913944@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-41913944
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the problem is that all programs expect time zone info to be in
/usr/share if TZDIR is missing.

Therefore the options are :
- make tzdata a dependency, forcing a full recompile a few times per year
- patch all programs to expect tzdata in /nix/var/db/tzdata
- make TZDIR a default system environment setting
- do nothing and get unexpected behavior until people understand the issue.
  On May 1, 2014 2:24 PM, "Peter Simons" notifications@github.com wrote:

> Well, cron has neither $TZ nor $TZDIR, so the responsibility for
> configuring TZDIR is with the code that sets TZ. I'm not sure whether
> that's the best solution, but it surely doesn't strike me as a bug. I
> certainly see no philosphical issue here. If your code says "TZ=...", then
> it must also say "TZDIR=..." to explain what this TZ name refers to. If
> your scripts don't do that, then your code has an implicit dependency. Move
> the responsibility for fulfilling that responsibility into the global
> system configuration strikes me as a bad idea.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/2447#issuecomment-41905730
> .
