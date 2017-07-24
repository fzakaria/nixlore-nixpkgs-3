From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade default gcc to 6.x
Date: Mon, 24 Jul 2017 17:14:15 +0000
Message-ID: <19456.c317491085@nixpkgs.nixlore.dev>
In-Reply-To: <19456@nixpkgs.nixlore.dev>
References: <19456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19456#issuecomment-317491085
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I've changed the nixos/gcc-6 jobset (as well as the nixos/staging jobset) to build on x86_64-linux only. Otherwise evaluation kept barfing with a Boehm out-of-memory error. (No idea why, given that master does evaluate...)

http://hydra.nixos.org/eval/1378105

The last eval (from > a month ago) showed only a handful of major failing dependencies (mostly clucene-core and akonadi, breaking a lot of KDE, and gnome-control-center, breaking some of Gnome). So I think we should fix those and then merge this into staging in a few days. Remaining failures can be dealt with as part of a ZHF push for 17.09.

@fpletz
