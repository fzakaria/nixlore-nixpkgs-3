From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.7 -> 1.4.9; tested on nixos
Date: Sun, 01 Jul 2018 21:59:32 +0000
Message-ID: <42826.c401636211@nixpkgs.nixlore.dev>
In-Reply-To: <42826@nixpkgs.nixlore.dev>
References: <42826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42826#issuecomment-401636211
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Michael Raskin <notifications@github.com> writes:
> `sb-concurrency` is a contrib module, it should be possible to nuke
> just it with less collateral damage than nuking threads completely.

probably sed make-target-contrib.sh and touch
obj/asdf-cache/sb-concurrency/test-passed.test-report at the right place

> https://gist.githubusercontent.com/7c6f434c/330a2d40f944191688a08ed522d8c77c/raw/15303b7cacccad94842d8c72d73cb67903d3f5d6/sbcl-1.4.9-aarch64.log

1 out of 25 total tests failed: SB-CONCURRENCY-TEST::FRLOCK.1.

maybe a timing problem

asking on irc #sbcl could give some ideas, e.g. if that is known issue

sometimes sbcl tests don't work on a platform and need to be marked
accordingly, but i would be surprised if this was the case here

sbcl 1.4.7 worked fine, but unfortunatelly i can't bisect this
