From: "01mf02" <01mf02@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Aspell returns an empty dictionary list
Date: Fri, 29 Dec 2017 17:55:32 +0000
Message-ID: <29492.c354478692@nixpkgs.nixlore.dev>
In-Reply-To: <29492@nixpkgs.nixlore.dev>
References: <29492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29492#issuecomment-354478692
X-GitHub-Login: 01mf02
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I tested the new aspell with ba4cefe4ae70cfb9121281f508ed5d9fa9dbc662 now. My test in the OP still returns no dictionaries. However, reading the commit message of ba4cefe4ae70cfb9121281f508ed5d9fa9dbc662, this is actually to be expected:

> [...] in some cases, when used as dependency by another derivation,
> the passed dictionaries will be missing. However, invoking aspell directly should be fine.

Aspell is used as a dependency by many other derivations, so that fix pretty seriously limits the usability of aspell.
Furthermore, ba4cefe4ae70cfb9121281f508ed5d9fa9dbc662 adds a patch to load the right dictionary directories, but does actually not enable the patch when building aspellWithDicts. I do not understand why ...
Any idea how to proceed here? Unfortunately, the committer of the fix, Rostislav Beneš, seems not to be on GitHub ...
