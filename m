From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.2.3_=E2=86=92_10.1?=
Date: Sat, 19 Dec 2026 14:00:26 +0000
Message-ID: <563157.c7868396908@nixpkgs.nixlore.dev>
In-Reply-To: <563157@nixpkgs.nixlore.dev>
References: <563157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563157#issuecomment-7868396908
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219140026.BZksF_TDk70kyDGdc9k7LTQJ7Xp45ImilEcDmonKp-Q@z>

> [@justinkb](https://github.com/justinkb) mind sharing the changes you're looked at for llvm? I haven't hit that particular issue.
> 
> I believe basing on 23 + fiddling with the patches through the patchFn can get a version through without needing the work of going full self bootstrapped via a 2 phase build. Maybe I'm wrong or something changed on master.

well, i quite substantially refactored some stuff, since clr ended up becoming a bit of a grab bag that ugly hacks kept getting shoved into. also, for example, there's no reason for the gpu targets stuff to be inside the clr derivation, it could simply be inside rocmPackages. there's also a bunch of stuff, like the openmp tool deadlock/livelock, that I had a different fix for (this other one looks better, altho, to be fair, the OMPT spec doesn't actually disallow what rocprofiler-sdk does, so this possibility is actually a spec defect so maybe it should be fixed in openmp itself (I did)), so it'll take some sorting out and i'm kinda busy. i'll see what i can do tho
