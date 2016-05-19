From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Better error reporting for androidenv when changing abiVersion
Date: Thu, 19 May 2016 18:00:01 +0000
Message-ID: <6783.c220404017@nixpkgs.nixlore.dev>
In-Reply-To: <6783@nixpkgs.nixlore.dev>
References: <6783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6783#issuecomment-220404017
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is an inherent tension here between wanting to cache for speed reasons and purity. The nix way would be to make `avdHomeDir` derivation somehow so we only generate it once, but IIRC the issue was that the emulator wants to write to it.

I'm closing this because it's clearly a weird corner case and not really worth fixing in code. Google picked this bug up if someone searches for the issue they'll find it along with the solution, and that's a reasonable fix IMO.
