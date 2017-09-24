From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixpkgs: poor mans doc blocks wip / rfc / etc
Date: Sun, 24 Sep 2017 19:51:48 +0000
Message-ID: <27394.c331735090@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394#issuecomment-331735090
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, for exceedingly simple combinators like `findSingle`, I look at three-line text description and if I'm not certain I look at the simple five-line implementation.  A one-page html would seem an overkill here, though there certainly are functions in `lib` where I wouldn't say so.

Speed: if I understand this correctly, `docs.*` will only be parsed and not evaluated normally, so the performance impact should be negligible.

Overall, the approach seems OK to me.  I didn't delve into any details (yet).  I would personally fear moving source of the docs too far from the code, even if `lib` is relatively stable (i.e. unchanging).
