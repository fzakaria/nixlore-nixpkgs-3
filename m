From: "MaddieM4" <MaddieM4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Journey to the Center of Hawkthorne (Game)
Date: Sun, 31 Aug 2014 18:56:12 +0000
Message-ID: <3887.c53997591@nixpkgs.nixlore.dev>
In-Reply-To: <3887@nixpkgs.nixlore.dev>
References: <3887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3887#issuecomment-53997591
X-GitHub-Login: MaddieM4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a bit of extra research into the matter of the test suite. When I resolved the easy issues, it became apparent that the test suite does not want to run in a headless environment, and is clearly depending on some Travis-CI-specific jiggery pokery.

The "which" error is, indeed, harmless - it's for determining the location of the 'love' binary, so that it can be automatically installed by the makefile if not present (ah, upstream hackiness, how we love thee). This variable is not used for any of the make targets we're triggering, so it doesn't hurt anything for this to be broken, and finding a distro-agnostic fix might be more trouble than it's worth.

It sounds like we're ready to go, as I've pushed fixes for the things brought up in the commit comments, and the rest of the issues are nonblocking.
