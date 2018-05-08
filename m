From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Test Failures (ZTF) for NixOS 18.09
Date: Tue, 08 May 2018 09:05:34 +0000
Message-ID: <40145.c387336215@nixpkgs.nixlore.dev>
In-Reply-To: <40145@nixpkgs.nixlore.dev>
References: <40145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40145#issuecomment-387336215
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course it's better if all the tests just worked, but I'm not sure what exactly to do about it?  It feels similar direction to the idea of updating a channel only if _all_ builds succeed (i.e. "hard ZHF" all the time).

I agree we should disable tests that always fail for a longer time, as that's clearly a waste of Hydra resources, so `meta.broken` or something similar can be used, as completely removing the tests from nixpkgs typically doesn't seem suitable (even in case the failure is for all platforms).  And we may consider adding (currently) reliable tests to release blockers, especially those that test something "important".
