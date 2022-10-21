From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord can't open links in Firefox
Date: Fri, 21 Oct 2022 21:05:25 +0000
Message-ID: <78961.c1287435984@nixpkgs.nixlore.dev>
In-Reply-To: <78961@nixpkgs.nixlore.dev>
References: <78961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78961#issuecomment-1287435984
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have two open PRs trying to fix this in general (not just fixing firefox from discord), with slightly different approaches.

Help making progress would be appreciated.

* #187293 - generic approach to swapping out xdg-open with something else, relies on programs picking it up from PATH or using an overlay and causing a lot of rebuilds
* #197118 - adds env var to xdg-open telling it to use the portal, and a config option to set it. Works for everything but needs to go via staging since it's a mass rebuild and doesn't help users who in general want to swap out xdg-open for something else, which is maybe less important. Does not help for opening files, only URLs.
