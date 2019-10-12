From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update to 19.09 breaks nixos-container with openvpn
Date: Sat, 12 Oct 2019 20:13:47 +0000
Message-ID: <71012.c541357856@nixpkgs.nixlore.dev>
In-Reply-To: <71012@nixpkgs.nixlore.dev>
References: <71012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71012#issuecomment-541357856
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the bigger bug than the actual bug is that it's hard to understand or in the doku is not listed how I can separate the channel / state from the container and the Host system.

This seems to me the bigger problem because one of the if not the most important feature of container is that you don't have to upgrade the whole system with all it's components at once. And reverting my whole system is also not really a option because in 19.03 there is a bug that makes it impossible to rebuild again and that bug is open since months.

I see that with `containers.<name>.path` there should be a way to define a different channel inside the containers but then you can't set a config value and there is nowhere any doku how you can configure your container otherwise. I would have to literally read hundredths of lines of code and understand it all perfectly to figure out how I would have to set it up.

When you have options in nixos what's the point if you don't document it in a way that it's usable? I had now for several months a system I could not rebuild anymore because somebody introduced a regression in 19.03 now finally I can update my system to 19.09 and something else breaks and it looks like that might take weeks if not months again.

I am not interested really in a bugfix for this bug, I just want to have the normal nixos feature inside the container (versioning / reverting)  and use the old version that worked.

Or maybe somebody can tell me how to setup a tun based network environment in a imperative nixos container I can't just have broken systems for months...

It starts to become mocking from your site, in the other bugreport with 19.03 I got asked to fix it myself, so you don't need a bugtracker just to receive PRs as far as I know you can issue PRs without a bugtracker, at least people would not waste their time to write bug reports.

I have 10 opened bug reports on this project the oldest from may 2017 so again what's the point in having a bugtracker. At least close em and say "wontfix" or something.

Sorry for that rant, but it's very frustrating.
