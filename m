From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2017 -> 2017-final
Date: Wed, 22 Aug 2018 18:51:14 +0000
Message-ID: <40826.c415139963@nixpkgs.nixlore.dev>
In-Reply-To: <40826@nixpkgs.nixlore.dev>
References: <40826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40826#issuecomment-415139963
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should state there's been a misunderstanding about the main purpose of `fixedHashes`, resulting into removal of one property I personally consider(ed) important.

_I can't blame anyone, as I didn't review this PR, knowingly focusing my energy to other nix* parts.  I almost don't use TeX anymore these years, so I "can't" really maintain it well, given my priorities around here... so it's more up to "you"._

The point was the *fixed* keyword &ndash; they were making the non-binary TeX packages fixed-output, so they stayed on the same nix store paths regardless of any mass rebuilds.  Yes, it's a little harder to update for the maintainer, etc.  but at that moment I wanted to save space, and this was a rather important part of that.

When upstream switched hashes (from md5), I chose to stay with sha1 at that moment, as it seemed sufficient (and this choice actually had a line of explanation in the comments; we had quite some discussions about git repo size blowup around that time as well), but I personally consider the hash choice a nitpick, really.

Well, you can consider getting this property back, e.g. with the 2018 update...
