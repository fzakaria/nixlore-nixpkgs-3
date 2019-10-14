From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Increase the system user id range
Date: Mon, 14 Oct 2019 00:03:40 +0000
Message-ID: <65698.c541472513@nixpkgs.nixlore.dev>
In-Reply-To: <65698@nixpkgs.nixlore.dev>
References: <65698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65698#issuecomment-541472513
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that the ranges defined in the systemd compile time options really don't matter that much, they're only used by systemd features like `ConditionUser=@system` and `systemd-sysusers` (which is apparently another way to allocate ids, maybe we could even use that for NixOS at some point).

The ranges in `login.defs` are only used for mutable users/groups added with `useradd`/`groupadd`/`newusers`.

And the ones in `update-users-groups.pl` are used by NixOS to allocate its declaratively defined users.

I added this info to a comment.

Also added links to the issues regarding runtime configuration of systemd ranges.
