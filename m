From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: downgrade mkl to 2019.4 due to confirmed bug
Date: Sat, 14 Dec 2019 21:45:36 +0000
Message-ID: <75611.c565756015@nixpkgs.nixlore.dev>
In-Reply-To: <75611@nixpkgs.nixlore.dev>
References: <75611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75611#issuecomment-565756015
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer to upgrade to MKL 2020, if it fixes the bug in question.  That said, a cursory glance at the release notes and bugfix log for 2019.5 and 2020.1 doesn't appear to mention this issue

If MKL 2020 doesn't fix the issue, I'd prefer a downgrade to the stable 2019.4 rather than patching the magic env var into every package using MKL; presumably Intel will fix this issue sooner or later and it seems like a maintenance headache for us in the Nix expressions.

I was also hitting a failure with https://github.com/NixOS/nixpkgs/pull/74893, but only in the MKL variant -- the FOSS variant builds and passes all its tests just fine.  I wonder if it's the same issue; I'll see if MKL 2020 fixes it.

EDIT: It looks like the release announcing 2020 has a link to a download page that only goes up to 2019.5?
