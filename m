From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove NIX_CFLAGS_COMPILE where possible
Date: Sat, 12 Oct 2024 22:45:59 +0000
Message-ID: <79303.c2408721723@nixpkgs.nixlore.dev>
In-Reply-To: <79303@nixpkgs.nixlore.dev>
References: <79303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-2408721723
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a correct way to disable includes getting added to NIX_CFLAGS_COMPILE for buildInputs in a stdenv or in a derivation?

I'm working on packaging rocm 6.2.2. I'd like to turn off the automatic include paths since cmake and pkg-config should be handling all that anyway - in practice we just get a giant pile of duplicate includes passed to clang.

So far I didn't find the correct way to turn it off. I'm assuming there is one since nix hook stuff is pretty flexible and I'm just doing it wrong.

Adding this to the compiler wrapper allows turning it off for that specific wrapper but it's super jank :(

```
substituteInPlace $out/nix-support/setup-hook --replace-fail '1/include"' '1/include-DONOTUSE"'
```
