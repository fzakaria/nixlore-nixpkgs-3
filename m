From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert restrictive validation behavior for DM/WM defaults in the X module
Date: Mon, 26 Mar 2018 15:30:45 +0000
Message-ID: <37276.c376208116@nixpkgs.nixlore.dev>
In-Reply-To: <37276@nixpkgs.nixlore.dev>
References: <37276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37276#issuecomment-376208116
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have applied this PR to my system and everything seems fine. When looking through the patch, I didn't see anything, that was off and you already took care of @jtojnar 's feedback, right? So .. LGTM

Yes, I just screwed up locally due to some merge conflicts and accidentally removed the wrong entry from the release notes, it's fixed now :-)

> On a personal note: I suppose it can't have been easy pulling back on this, when you already put your time into developing it. I want to thank you and commend you for being able to stay cool about everything, even when the discussion got heated. I'm glad we share a community.

first of all I really appreciate that you add this sort of personal note! The thing is, I obviously underestimated the consequences of my patch(es) for the X server and I'd like to avoid any unnecessary breackage (several people asked to fix/revert this in the second PR so I decided to go ahead for now). In case I have more time we could discuss even more about this, but right now I unfortunately have to assign this job to other contributors.

I think that the aspect with the unnecessary high breackage @bendlas stated here and in the original PRs is why we should do the revert for now (and backport the revert to `18.03` to avoid any more unexpected breackage). Then we could reopen #11064 and continue discussing there to find a better solution for 18.09, right?
