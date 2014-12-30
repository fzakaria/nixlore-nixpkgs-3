From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enableParallelBuilding should be enabled by default
Date: Tue, 30 Dec 2014 18:42:54 +0000
Message-ID: <5489.c68383876@nixpkgs.nixlore.dev>
In-Reply-To: <5489@nixpkgs.nixlore.dev>
References: <5489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5489#issuecomment-68383876
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @7c6f434c: I agree that the very first step, if any at all, has to be to change the default of `nix.buildCores` from 1 to 0. (Currently there's no make-level parallelism by default.) IIRC there were very painful discussion about these things (years ago).

That discussion was when I lost any faith in any global solutions for
configurability in NixOS or NixPkgs. I would refrain from changing any
_defaults_, to be honest (I am in favour of somewhat cautious defaults,
and I am also afraid that touching defaults can cause a new painful
discussion). I think that having enableParallelBuildingByDefault option
plus nix.buildCores option create a small barrier of entry into the 
possibly buggy area, which reduces the number of users not understanding
what they do but using somewhat less stable options, but still allows
making a concious choice to do some testing.
