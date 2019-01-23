From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin llvm failure on staging-next
Date: Wed, 23 Jan 2019 05:27:07 +0000
Message-ID: <54370.c456675063@nixpkgs.nixlore.dev>
In-Reply-To: <54370@nixpkgs.nixlore.dev>
References: <54370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54370#issuecomment-456675063
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haha, well that's good to know! :laughing: 

FWIW this is apparently a pain to fix "properly", it looked to be finally settled today:
https://bugs.llvm.org/show_bug.cgi?id=36651#c9

But on mailing list folks are saying this fix causes breakage w/their toolchains :(.

So far those are both based on GCC 4.8 (!) which is supposed to work but I think for our purposes that's ... an acceptable loss, especially if it's only temporary while upstream sorts it out.

Not sure the changes backport easily, they certainly can't just be cherry-picked unfortunately.  Should revisit in a few or when someone on our end has time to port them/investigate :).
