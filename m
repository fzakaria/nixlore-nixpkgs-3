From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: `fetchpatch` -> `fetchurl` (followup to #20206)
Date: Sun, 06 Nov 2016 23:25:52 +0000
Message-ID: <20208.c258719659@nixpkgs.nixlore.dev>
In-Reply-To: <20208@nixpkgs.nixlore.dev>
References: <20208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20208#issuecomment-258719659
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I expect this "lower sensitivity" of the first character is because of nix just disregarding bits that overflow the hash length. (It's base32 and 256 = 51*5 **\+ 1**.) Maybe it would be nicer for nix to outlaw such extra bits, but I'm digressing...

Ugh. =/ I assume one is not supposed to randomly change the hash to
check that it will fetch cleanly (which was something what I did there),
but I have no idea how else I could do that.

> Pushed a fixed up version: 83f28fdd73.
> 
> Let me fix nix: https://github.com/NixOS/nix/pull/1121

Yay!

Thanks for both!
