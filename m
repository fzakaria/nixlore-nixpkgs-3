From: "collinfunk" <collinfunk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] coreutils: 9.12 -> 9.13
Date: Thu, 24 Dec 2026 00:05:41 +0000
Message-ID: <606672.c8013940533@nixpkgs.nixlore.dev>
In-Reply-To: <606672@nixpkgs.nixlore.dev>
References: <606672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606672#issuecomment-8013940533
X-GitHub-Login: collinfunk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is almost certainly because of this commit, which added some tests to catch issues with non-glibc implementations: https://github.com/coreutils/gnulib/commit/0963e8840eb02bb2e568ffb697498df461a4b7da

Skipping it, as done in your patch, seems pretty straightforward. I'd have to do some more testing to see if I could get it to work in the sandbox. Obviously, I would like to, in order to minimize the work required by distributions, but I am a bit concerned about making the test too easy to pass, i.e., generally `/etc/services` should exist and therefore these functions should work.
