From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] Merge kde5
Date: Tue, 20 Jan 2015 00:50:09 +0000
Message-ID: <5786.c70586805@nixpkgs.nixlore.dev>
In-Reply-To: <5786@nixpkgs.nixlore.dev>
References: <5786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5786#issuecomment-70586805
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I cleaned this up a bit, besides adding documentation.

There is more on this in the documentation, but autonix is a toolkit I created to automate packaging large collections of software, like KDE.

I updated kde-applications to 14.12.1. I am going to wait on updating kde-frameworks to 5.6 because plasma-5.1 requires kde-frameworks-5.5; plasma-5.2 is due at the end of the month and I plan to update kde-frameworks and plasma together then.

Everything builds, except 4 packages from kde-applications. Two of those packages are intended for KDE developers, so I'm not worried about the breakage. The remaining two packages with failing builds have been disabled.

The only remaining runtime bugs that I am aware of are all upstream. That includes: minor graphics glitches with QML2, broken Breeze window decoration (so we use Oxygen instead), and missing polkit agent (fixed upstream in plasma-5.2).
