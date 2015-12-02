From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra OOM NixOS test failures
Date: Wed, 02 Dec 2015 10:04:19 +0000
Message-ID: <10828.c161245411@nixpkgs.nixlore.dev>
In-Reply-To: <10828@nixpkgs.nixlore.dev>
References: <10828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10828#issuecomment-161245411
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building gnome3 gdm test, it's quite disk seek intensive, though not bandwidth intensive.

With `msize=1MB` takes 01:14 min, with `msize=262KB` takes 01:09 min, without msize takes 01:06 min. I'd say there's no difference.

Without msize tests run even at 256mb.

@edolstra, what could be an intensive nixos vm test that would benefit from a big 9p payload? Or do you know of any issues with hydra if we don't have a big payload? Otherwise we'd remove `msize` and reduce the overall ram usage of tests as @wizeman suggests.
