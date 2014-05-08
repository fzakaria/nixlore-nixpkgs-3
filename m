From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchurl: add code to clean changing stuff from patches
Date: Thu, 08 May 2014 12:36:33 +0000
Message-ID: <2570.c42544490@nixpkgs.nixlore.dev>
In-Reply-To: <2570@nixpkgs.nixlore.dev>
References: <2570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2570#issuecomment-42544490
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I'm not sure if the simplified expression still covers all cases I tested.
- Covering more cases: my general idea was that when we find a new hash change, we can change the expression, typically without changing hashes of most cases (as the output on the will likely be the same). I think it will be long before we discover some (I'm lazy -- deferring work that might not be needed :).
- The `\t` char _does_ typically occur, just before the date (instead of space, no idea why). Using `[[:space:]]` should be fine, though I couldn't imagine someone using any other space.
- Why changing `fetchurl`: most people are used to `fetchurl`, and they would use it even in cases where they really "want" to use `fetchpath` (perhaps even not knowing about it). That's the "principle of least surprise" I mentioned. However, if you disagree, `fetchpatch` sounds good to me. (I was even planning the stripping feature anyway, exactly because of the reason you state.)
