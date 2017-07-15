From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Gnuradio: Enable Darwin Support
Date: Sat, 15 Jul 2017 20:54:40 +0000
Message-ID: <27344.c315562019@nixpkgs.nixlore.dev>
In-Reply-To: <27344@nixpkgs.nixlore.dev>
References: <27344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27344#issuecomment-315562019
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad you liked it!
Regarding the qwt commits:
Darwin building was already enabled but failing, and adding AGL allowed the build to succeed. The fixupPhase basically enabled proper linking to it as a dependency. I can still squash them, but the latter doesn't affect the success/failure of the build.

For the rest of it, I made sure any changes required for darwin were committed *before* enabling darwin building. For example d3d567e has prerequisites for gr-ais darwin compilation, but darwin is not enabled till a later commit. None of the commits break the build, but some may prevent the build from breaking in preparation for darwin building. For some reason Github is showing the commits in the wrong order, which makes it a little confusing to look at. They show up correctly in git log though. Should I try to get the timestamps in order or is it fine?

Is there any way to "test" if git-bisect is broken by any of my commits? Running git bisect start on a clean copy of my branch shows no errors (although I haven't had the chance to use it so I'm not familiar).

thanks for taking the time to review this, this is my first real attempt to contribute to nixpkgs and I really appreciate it
