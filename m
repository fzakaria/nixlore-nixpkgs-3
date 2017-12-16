From: "nickbeljaev" <nickbeljaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solvespace2x: init at 2.x
Date: Sat, 16 Dec 2017 01:02:38 +0000
Message-ID: <32651.c352147965@nixpkgs.nixlore.dev>
In-Reply-To: <32651@nixpkgs.nixlore.dev>
References: <32651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32651#issuecomment-352147965
X-GitHub-Login: nickbeljaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade to 17.09
1. nix-env -iA nixos.solvespace -> fatal bugs in solvespace runtime, program not usable
2. nix-build -A solvespace2x (with sha256) -> cmake error - empty intree lib dir
3. nix-build -A solvespace2x (without sha256) -> usable prog ver2.3
4. nix-build -A solvespace -> Illegal instruction in runtime start

We can discard version about wrong sha256, because error cmake must be later hash check?

May be problem in wrong Nix tree? I'm pull NixOS/nixpgs, and use as src in 17.03 .. 17.09 system?
No, this discarded - build from tree nixpkgs-channels/nixos-17.09 eq build from master tree.
