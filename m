From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swap: allow using fallocate for swapfiles
Date: Tue, 22 Dec 2026 14:16:02 +0000
Message-ID: <589996.r6461585056@nixpkgs.nixlore.dev>
In-Reply-To: <589996@nixpkgs.nixlore.dev>
References: <589996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589996#pullrequestreview-6461585056
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222141602.w09IJQud280LbmYsY9M0GPXb5VipeTgF5zhWxZF6MA8@z>

Changes requested.

I'm requesting changs on the test. I don't have enough information to comment on the internals of fallocate, so that's my only blocker. Other comments:

- Your commit messages should be lowercase; it's `scope: init`, not `scope: Init`. 
- Could we consider `fallocate --posix`? From what I can see plain fallocate fails on filesystems without native support, but `--posix` uses `posix_fallocate` which can fall back to writing the blocks.
- You should probably consider a changelog entry, for now in `rl-2705.section.md`.
