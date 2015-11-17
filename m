From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make mkDerivation lazier
Date: Tue, 17 Nov 2015 20:42:38 +0000
Message-ID: <11094.c157500380@nixpkgs.nixlore.dev>
In-Reply-To: <11094@nixpkgs.nixlore.dev>
References: <11094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11094#issuecomment-157500380
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it doesn’t rebuild because that part is in the topmost layer, not the innermost, right?

@vcunat As you said, we need to know the reverse dependencies to filter invalid packages. For reference, [here](https://hackage.haskell.org/package/packdeps-0.4.1/docs/src/Distribution-PackDeps.html#getReverses) is the algorithm that does it for Hackage on http://packdeps.haskellers.com/.
