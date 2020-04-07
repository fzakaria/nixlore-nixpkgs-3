From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] notmuch: set emacs off by default
Date: Tue, 07 Apr 2020 16:07:41 +0000
Message-ID: <84610.c610477189@nixpkgs.nixlore.dev>
In-Reply-To: <84610@nixpkgs.nixlore.dev>
References: <84610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84610#issuecomment-610477189
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't know why the split outputs got broke during my build trials, as a maintainer of this package, if you feel this is a game changer for you I'd be ready to dive deeper into this. The issue was that I got `rmdir: directory not empty` errors for `$out/share` - no idea how that worked before.

My suspicion is that the emacs files weren't moved and as a consequence `multiple-outputs.sh` failed. That's why personally I like to avoid splitting outputs because Nixpkgs' `multiple-outputs.sh` is not that reliable.

BTW, just for the record, even with the current state of the derivation, the split outputs don't help removing the derivation's reference to emacs, unless you build it yourself with `withEmacs = false;` I just wanted that to be the default for `neomutt` because adding an overlay for that means you build both notmuch **and** neomutt in order to save 150Mb of Emacs.
