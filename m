From: "uskudnik" <uskudnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: init at 0.24.0
Date: Thu, 04 Oct 2018 17:56:33 +0000
Message-ID: <47864.c427112464@nixpkgs.nixlore.dev>
In-Reply-To: <47864@nixpkgs.nixlore.dev>
References: <47864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47864#issuecomment-427112464
X-GitHub-Login: uskudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Yup, that was my feeling too (so, better deb than nothing).

I actually started off with source but had issues getting nodejs / npm to install `electron_prebuilt` and at some point gave up on that approach and decided to try with deb which turned out to be very simple (basically following the wiki and some inspection of apps with electron, e.g. signal).

My suspicion was that a [custom version](https://github.com/brave/browser-laptop/blob/master/docs/buildingReleases.md) of both electron and electron_prebuilt was at play but in the end I didn't pursue that avenue long enough to say anything too definite. But I'm also quite new to packaging apps so I might have missed something obvious.

I was also not aware of issues of binary packages breaking so if that's the case we might want to just close it and prevent headaches.

Also, brave is performing [major changes](https://github.com/brave/brave-browser) so I'm not sure how much of an effort it makes sense to spend on something that is getting deprecated in near future.
