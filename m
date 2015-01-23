From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] Merge kde5
Date: Fri, 23 Jan 2015 15:05:27 +0000
Message-ID: <5786.c71205805@nixpkgs.nixlore.dev>
In-Reply-To: <5786@nixpkgs.nixlore.dev>
References: <5786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5786#issuecomment-71205805
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra There are three options for maintaining the KDE 5 packages:
1. Package everything by hand, no automation for updates,
2. Adopt an existing auto-update solution, or
3. Create a new auto-update system.
I think we both agree that option 1 is not practical for a software collection of this size. I considered option 2, specifically, adopting the KDE 4 updater. However, KDE 5 is packaged somewhat differently, so by the time I made the necessary modifications to the KDE 4 updater, it would have been an entirely different system. I came to the conclusion that trying to adopt any of the other single-purpose updaters would have led to the same end: yet another single-purpose updater.

I wrote autonix because I have the same concern that you do about all these single-purpose updaters. This is not just an auto-updater, it is a library for writing auto-updaters. I think it is powerful enough to replace all our single-purpose updaters, and I hope it eventually will. (Although, I know a few maintainers are ideologically opposed to the use of Haskell anywhere.) It also has features beyond other auto-updaters, namely: dependency resolution. (Dependencies between packages in the same collection are entirely automatic. Dependencies on packages elsewhere in Nixpkgs requires some manual intervention to map the names correctly.)

Having said all that, I'm willing to cast all this aside, if you have a better suggestion about how to maintain the KDE 5 packages.
