From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Thu, 15 Oct 2015 11:52:00 +0000
Message-ID: <8299.c148364775@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-148364775
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga Indeed, we can add `steam-native` as a low priority package. I'll get to that later.
@yochai Thanks for the testing! I've added `corefonts` to the chrootenv.

Let's break down problems:
1. Ugly fonts in the Steam itself.
2. Invisible Hebrew (possibly any non-English) text in the DotA 2 chat.
3. Invisible player's name, hero name and level.

@jagajaga has all the set even with `corefonts`, for @yochai (2) and (3) were fixed with `corefonts` and (1) was not reproduced, correct? @jagajaga, sadly I can't reproduce (1) at all.

What's your `fonts` configuration in NixOS? We have `fonts.conf` from the host system propagate into the environment, so I guess differences in our `fonts` setup play a role.
