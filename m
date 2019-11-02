From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sequoia fails at checkPhase
Date: Sat, 02 Nov 2019 21:56:19 +0000
Message-ID: <70646.c549084748@nixpkgs.nixlore.dev>
In-Reply-To: <70646@nixpkgs.nixlore.dev>
References: <70646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70646#issuecomment-549084748
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lheckemann I noticed you've marked sequoia as broken in [5aa4b19#diff-931adf691a3139ba4385037860e7e086](https://github.com/NixOS/nixpkgs/commit/5aa4b1994629ed0701b8b6d6e094da9d7d912721#diff-931adf691a3139ba4385037860e7e086) . Even if a package fails to build on hydra butt doesn't fail locally, does it mean we mark it as broken in its `meta`? Doesn't sound right to me..

@doronbehar That's was the motivation for the issue being opened. If we bump `ulimit` in preCheck and unmark it as broken I think we should be good. ofborg can serve as testing perhaps similar to hydra.
