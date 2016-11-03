From: "cklin" <cklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchapt: fetching Debian-compatible packages
Date: Thu, 03 Nov 2016 06:02:40 +0000
Message-ID: <20072.c258069806@nixpkgs.nixlore.dev>
In-Reply-To: <20072@nixpkgs.nixlore.dev>
References: <20072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20072#issuecomment-258069806
X-GitHub-Login: cklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Thank you for elaborating your thoughts!  I have some experience with purely functional programming languages, so I do appreciate the value and beauty of purity and determinism.

Let us temporarily ignore infrastructure problems (e.g., sandbox builds) and consider only how non-determinism fits into The Nix Way of Things.  And here our perspectives differ slightly.

Technically, `fetchapt` contains two sources of non-determinism: `readFile` and `currentTime`.  Since `fetchapt` reads only content-addressable Nix store paths (i.e., transitive outputs of `nix-prefetch-url` and `fetchurl`), its use of `readFile` is practically deterministic.  And we can replace `currentTime` with a parameter `nondeterminismVersion`, whose value is defined and updated by the user.

This version of `fetchapt` would be deterministic, within the scope of a Nix store.
- When `nondeterminismVersion` is 227, `fetchapt` always produces the same cached result.
- User updates `nondeterminismVersion` to 228, `fetchapt` downloads a new package.
- User can roll back with `nixos-rebuild switch --rollback`.  No surprises here.
- User reverts `nondeterminismVersion` to 227, `fetchapt` also reverts to cached previous result.
- User can revert `nondeterminismVersion` to even earlier values, and `fetchapt` will return the corresponding results, assuming that cached derivation output has not been garbage collected.

Despite all the shenanigans that are supposedly happening in `fetchapt`, within the scope a single Nix store it is very well behaved.  Which, to me, attests to the power and flexibility of the Nix design.  And you can support this type of non-determinism, today, by adopting two rules:
- Allow `readFile` only on content-addressible Nix store paths,
- Prohibit `currentTime`; instead require any non-deterministic behavior to be controlled by `nondeterminismVersion` (which establishes central control and makes them easily identifiable).
- And, of course, resort to non-determinism only when necessary.

What you lose (and I think this is the source of the philosophical objections) is repeatability across Nix stores.  Having the same `nondeterminismVersion` does nothing to guarantee that two Nix installations will produce identical results.  And your ability to roll back is limited to your cached derivations.  Even then, the situation is not complete anarchy: `fetchapt` always produces content-addressible results, so you can establish correspondences among `fetchapt` outputs (even across independent Nix installations!) by match the Nix store paths.

Speaking as a user, I consider optional, controlled non-determinism essential for the future of Nix.  The functional programming community once faced a similar dilemma.  Around 20 years ago, they finally abandoned the mindset that a purely functional program must necessarily implement a fixed input-output mapping.  And I think the community (and the world) is now a better place because of it.  I am hopeful that Nix will similarly evolve to meet the ever greater expectations of its users.
