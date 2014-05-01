From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Thu, 01 May 2014 12:24:25 +0000
Message-ID: <2447.c41905730@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-41905730
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, cron has neither `$TZ` nor `$TZDIR`, so the responsibility for configuring TZDIR is with the code that sets TZ. I'm not sure whether that's the best solution, but it surely doesn't strike me as a bug. I certainly see no philosphical issue here. If your code says "TZ=...", then it must also say "TZDIR=..." to explain what this TZ name refers to. If your scripts don't do that, then your code has an implicit dependency. Moving the responsibility for fulfilling that dependency to the global system configuration seems like a bad idea.
