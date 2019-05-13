From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: fix musl cross compilation
Date: Mon, 13 May 2019 15:48:08 +0000
Message-ID: <61250.c491878438@nixpkgs.nixlore.dev>
In-Reply-To: <61250@nixpkgs.nixlore.dev>
References: <61250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61250#issuecomment-491878438
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim That's very odd. You also have only `TOTAL: 332` many tests, while I have `TOTAL: 616`.

I get the same error on your commit.

As per your ticks in the issue description, you're building on NixOS with sandboxing, just like me.

However, I have the suspicion that some impurity made it into my build. I've just built it on another NixOS machine, and the issue did not occur. For the builds on my Ubuntu machine, I use nix's `--builder` command to build on a remote NixOS machine. Maybe some dependency of `coreutils` was previously built on Ubuntu without sandboxing and results in this difference. I will try and find out whether I can identify the difference between the two.

This does not explain, however, why I see the same test failure between glibc and musl when building coreutils only on Ubuntu, where nixpkgs isn't involved at all.
