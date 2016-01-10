From: "ysangkok" <ysangkok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cyrus-sasl is broken on staging
Date: Sun, 10 Jan 2016 10:56:18 +0000
Message-ID: <12279.c170334283@nixpkgs.nixlore.dev>
In-Reply-To: <12279@nixpkgs.nixlore.dev>
References: <12279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12279#issuecomment-170334283
X-GitHub-Login: ysangkok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin The patch was necessary for building on FreeBSD, if I recall correctly. As the patch was from LFS, I did not consider the possibility that it could break the package on Linux. I realize now that this was a bad call on my part, future FreeBSD patches will be tested on Linux too. I don't have a Darwin machine available, but I think the possibility that I will accidentally break Darwin, but not Linux, while working on FreeBSD (which has similarities with Darwin) support is small.

The patch itself mentions "parallel build fixes" in the description, it could be that that was the problem while building on FreeBSD. Worryingly, it also mentions "security fixes", but I don't know for sure which changes that refers to (maybe the ones to `pwcheck/pwcheck_getspnam.c`?)...
