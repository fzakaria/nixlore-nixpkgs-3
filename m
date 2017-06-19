From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get rid of gcc-cross-wrapper
Date: Mon, 19 Jun 2017 18:03:08 +0000
Message-ID: <26007.c309519203@nixpkgs.nixlore.dev>
In-Reply-To: <26007@nixpkgs.nixlore.dev>
References: <26007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26007#issuecomment-309519203
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'm starting to think while there definitely is some regressions, the PR just is just getting bigger and older and it would be nice to merge and then deal with them---not many people are doing cross compilation anyways.

The known regressions are currently:

 - [ ] gcc `build != target == host`, only used when bootstrapping a new platform
 - [ ] mingw_w64, obsoleted by @DavidEGrayson's work long-term anyways
 - [ ] lynx on Raspberry Pi, just a random test to my knowledge

If we choose to deal with those later, the remaining work is:
 - [x] Use `tr` for old bash support (about to rebase for that)
 - [x] Ensure there is no darwin mass rebuild
 - [ ] Get a review as this is big

It's been a while since I had one of these  reviewed. Would @bjornfor, @matthewbauer, or @dezgeg be interested? @dezgeg I also give you final say on whether it's OK to temporarily break gcc like that.
