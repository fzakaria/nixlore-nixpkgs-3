From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert restrictive validation behavior for DM/WM defaults in the X module
Date: Sat, 24 Mar 2018 23:45:20 +0000
Message-ID: <37276.c375933263@nixpkgs.nixlore.dev>
In-Reply-To: <37276@nixpkgs.nixlore.dev>
References: <37276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37276#issuecomment-375933263
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I have applied this PR to my system and everything seems fine. When looking through the patch, I didn't see anything, that was off and you already took care of @jtojnar 's feedback, right? So .. LGTM

On a personal note: I suppose it can't have been easy pulling back on this, when you already put your time into developing it. I want to thank you and commend you for being able to stay cool about everything, even when the discussion got heated. I'm glad we share a community.

@nbp my most concise answer is: Nobody seems to want to own this feature and deal with the tickets falling out from it, including applying all the necessary `plainX` across nixos. Do you?

My slightly longer answer is: You want to require users, whose configurations have worked so far, to add a flag to express that they want to keep their configuration working? From the concepts I recognize, this is called a deprecation. So you want to deprecate undeclared X sessions. For the gain of preventing newbie mistakes. OK. I have a couple of questions:

- What alternatives for preventing this particular mistake have been discussed?
- How big is this problem, in the space of common newbie mistakes?
- Why start with a hard error?
- What's the set of modules affected by this change?

@vcunat it seems, you were a proponent of https://github.com/NixOS/nixpkgs/issues/11064
Have you been following?
