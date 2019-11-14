From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: angr
Date: Thu, 14 Nov 2019 03:51:15 +0000
Message-ID: <67413.c553712629@nixpkgs.nixlore.dev>
In-Reply-To: <67413@nixpkgs.nixlore.dev>
References: <67413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67413#issuecomment-553712629
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been writing PRs, for packaging missing `angr` requirements into `pythonPackages`.
Some are being accepted, some are still pending; But unfortunately, some may not have their place in this repo: as per  @jonringer's [comment on #68428](https://github.com/NixOS/nixpkgs/pull/68428#pullrequestreview-316668189-body-html) .

I started wondering couple of weeks ago if I should not even put all my work for `angr` in a repo separated from `nixpkgs` (something like  [mozilla/nixpkgs-mozilla](https://github.com/mozilla/nixpkgs-mozilla)).
This would be much less troublesome to maintain (less load on `nixpkgs`, lower standards for custom packages), especially considering the poor state of their engineering practices (although they are deploying efforts to improve it).

However, I do not have time, nor the knowledge, to make such a repository; And it is very unlikely that the core `angr` team will do, as they have a very small user base using NixOS, and other engineering priorities.

And I still saw some value PRing things here, as a couple of more "general use" packages were missing.

In the end, I learned about NUR very recently, so that might be a path to explore to get the package available quickly, and leave time to make a solution the `angr` team can have more control on.
