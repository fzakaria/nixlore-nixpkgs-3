From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Sun, 07 Jan 2018 19:42:04 +0000
Message-ID: <33057.c355846922@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-355846922
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Really, try it.)

Thanks.  I knew this part of the difference well.  It's not really unexpected that `derivation` primitive evaluates `name`, if you know it's a substring of `outPath` &ndash; still, your PR's explicitness *is* an advantage.  In my eyes the performance could be rather significant, as we now want to run lots of automatic checks, for example.

OK.  I'll try to find time to review this PR in detail, including the performance impact and relation to my WIP on that.  EDIT: but someone else feeling strongly about this may overtake me, of course.

From a brief look, I think `.meta.name` will be missing the suffix added by cross-compilation &ndash; I guess that's not intentional?  I suppose it will be best to have a let-binding that is used twice &ndash; once without the assertion and once with it.
