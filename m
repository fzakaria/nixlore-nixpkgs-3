From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: add toposort, nixos: use toposort for fileSystems to properly support bind and move mounts
Date: Fri, 19 Aug 2016 13:43:56 +0000
Message-ID: <11484.c241021882@nixpkgs.nixlore.dev>
In-Reply-To: <11484@nixpkgs.nixlore.dev>
References: <11484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11484#issuecomment-241021882
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to have `toposort` in lib to use set instead of a list in #17822 and to nicely integrate hidepid there. Also I don't think that it would hurt having it for `fileSystems`, too -- it won't make things worse and may help somebody. At least it's some determined and logical order that we can document and expect people to understand its limitations.

@oxij, do you want to rebase it by yourself? I'm willing to do the job if you lack motivation;
@lethalman, are you still opposed to this? My point for having it is that it allows to cleanup things more (see #17822) and gives some benefits -- I don't expect systemd in initrd on any short term (I actually have tried to add it and dracut, but got enormous initrd size increase and lots of broken FHS assumptions and dropped the idea).
