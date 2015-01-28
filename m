From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Glibc with shell
Date: Wed, 28 Jan 2015 11:02:13 +0000
Message-ID: <4998.c71816223@nixpkgs.nixlore.dev>
In-Reply-To: <4998@nixpkgs.nixlore.dev>
References: <4998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4998#issuecomment-71816223
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy sorry to hear :cry:

@vcunat yeah I try to open issues first but indeed they seldom come to resolutions. This is not unique to NixOS though, it's because of the come-all model of github I suppose. People without a strong opinion abstain from commenting, but so do people with opinions but no time to look at a complex issue. That leads to lingering issues.

In this particular case though I'm a bit disappointed by @edolstra not commenting any more after saying he wasn't enthousiastic. What does that mean, that:
-  if someone else decides to merge it and follow up on trouble, it's fine?
- he doesn't want it at all?

Since he's the big boss it doesn't feel right to merge big-impact things without his explicit approval, but OTOH this is git and everything can be reverted.

It just seems rather confrontational to merge in the absence of communication and I'd like to have a policy about that.

@edolstra did comment on this PR indirectly in https://github.com/NixOS/nixpkgs/issues/1424#issuecomment-71630803

It comes down to 

| package glibc+sh | patch glibc during build |
| --- | --- |
| \+ doesn't patch upstream source | \- patch source |
| \+ build-time behavior identical | \- build-time behavior different, with theoretical issues |
| \- adds bash dependency to entire system | \- dependency on /bin/sh is hidden |
| \- adds extra build stage | \+ no extra stage |
| \+ runtime doesn't use /bin/sh | \- runtime behavior unchanged |

Reopening for further discussion, hopefully more definite this time.
