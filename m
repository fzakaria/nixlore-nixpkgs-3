From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Usability: warn about nonexistent phases
Date: Sun, 03 Mar 2019 16:03:48 +0000
Message-ID: <56785.c469036628@nixpkgs.nixlore.dev>
In-Reply-To: <56785@nixpkgs.nixlore.dev>
References: <56785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56785#issuecomment-469036628
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is anything fundamentally speaking against requiring all attributes that are not expected by any phase to be part another attribute itself, for example one would set env.customAttr instead of customAttr.
Then the phases could make their used subset known - if any attributes are in the top level instead of env and not used by any phases, that'd throw an error.
Ideally, this would also be recursive, meaning that for example the builder could depend on the phases, meaning if I set patches in a derivation that overrides the builder with one that doesn't use patchPhase, that would give an error - to enable this we'd have to make sure we can discern between arguments passed into mkDerivation and defaults given by mkDerivation itself.
The problem I see with this approach would be worse usability when overriding phases, since you'd have to use an attribute set to define a phase instead of just a simple string.
