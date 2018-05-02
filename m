From: "jasoncarr0" <jasoncarr0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE not showing any window borders in 18.03
Date: Wed, 02 May 2018 01:54:29 +0000
Message-ID: <38870.c385842149@nixpkgs.nixlore.dev>
In-Reply-To: <38870@nixpkgs.nixlore.dev>
References: <38870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38870#issuecomment-385842149
X-GitHub-Login: jasoncarr0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My error was likely related to qt versions. Fixed by removing version of spectacle  which was more recent than expected for the release I was on (spectacle was version 18.04 from unstable, expected version was 17.12 or earlier). The segfault was coming in from a plugin inside qtbase.

So this _might_ be related as there may be other errors with qt versions, as mentioned in the other issue.
