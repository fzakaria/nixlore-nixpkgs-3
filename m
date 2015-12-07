From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: add toposort, nixos: use toposort for fileSystems to properly support bind and move mounts
Date: Mon, 07 Dec 2015 11:22:37 +0000
Message-ID: <11484.c162492633@nixpkgs.nixlore.dev>
In-Reply-To: <11484@nixpkgs.nixlore.dev>
References: <11484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11484#issuecomment-162492633
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just easier to define after and before systemd options in the mount options, instead of trying to be clever.

I disagree with this PR as it adds a broken solution for something that can be solved manually with systemd mount overrides, sorry.

It really should be enough to `systemd.mounts.foo = { before = [ "some-other.mount" ]; }`.
