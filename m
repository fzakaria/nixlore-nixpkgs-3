From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells-environment: Add environment.homeLocalBinInPath
Date: Thu, 07 May 2020 01:16:01 +0000
Message-ID: <87058.r407088943@nixpkgs.nixlore.dev>
In-Reply-To: <87058@nixpkgs.nixlore.dev>
References: <87058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87058#pullrequestreview-407088943
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I agree with @andir; this is not needed.  In fact, since `homeBinInPath`'s default was flipped to false in #72584 and since adding ~/bin/ to PATH via `extraInit` is so straightforward, I think it makes sense to deprecate and remove `homeBinInPath` eventually.  (I'm sympathetic to edolstra's comment in #72584 about this being unnecessary churn, so I'm not in a hurry for this, but I think we should be moving in the direction of _fewer_ of these add-to-PATH options rather than adding more.)
