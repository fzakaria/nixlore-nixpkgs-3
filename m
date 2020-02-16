From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchCargoTarball: backport to 20.03
Date: Sun, 16 Feb 2020 17:53:11 +0000
Message-ID: <79981.c586733799@nixpkgs.nixlore.dev>
In-Reply-To: <79981@nixpkgs.nixlore.dev>
References: <79981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79981#issuecomment-586733799
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The second commit includes the bugfix at an infra level, which means the application bugfix PRs are unnecessary to backport.  For example, this was red on master, but is now green, after the second commit was merged to master:

https://github.com/NixOS/nixpkgs/pull/80219
https://hydra.nixos.org/job/nixpkgs/trunk/xidlehook.x86_64-linux

This means we don't need to backport all of the individual application changes, except when there's some real change that's actually needed (like bumping a version, security fix, etc.).

Aside from this PR, the only other change that I'd like to pre-emptively backport is this one, which changes the default cargo fetcher implementation to match master, so that the `cargoSha256` values are (out of the box) equivalent between the staging branch and master branch:
https://github.com/NixOS/nixpkgs/pull/79978

As with all of these, the only purpose of backporting is to make it easier for maintainers to cherry-pick Rust applications, since otherwise they'd have to re-compute the `cargoSha256`.
