From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/version: obfuscate stateVersion to discourage modification
Date: Sun, 23 Feb 2020 18:35:49 +0000
Message-ID: <80907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80907
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Many users get the impression of having to update stateVersion when
upgrading their channel, and cause subtle or obvious breakage.

This happened repeatedly, despite nixos-generate-config adding
5 lines of comment around the definition.

Because the value of stateVersion is a NixOS version, e.g. "19.09",
people were tricked into believing this option sets the state ("system
version") of their system, when instead it sets the system version
of the state to stay compatible with.

This commit changes nothing about stateVersion itself, to ensure
backwards compatibility with uses of stateVersion inside and outside
of nixpkgs.

Instead, it now sets stateVersion to an expression that doesn't look
like a NixOS version, and should not invoke the notion of needing to be
updated.

Example configuration snippet:
system.stateVersion = lib.nixos.decodeStateVersion 2989;

Some effort is made to prevent decoding to invalid versions, but
those can still be set.

This is only for newly generated configurations, and the obfuscation
can be bypassed by just setting stateVersion to e.g. "20.03" directly,
without encoding/decoding.

###### Things done

- [x] Generated ISO and installed a new system
- [x] Tried a few encoded values, passed sanity check as expected
- [ ] Good error handling for values like "unstable" and "nixos-unstable"
- [ ] Revise the comment above it?

###### Things to question

- Do we never need a `stateVersion` newer than `config.system.nixos.release`?
- Do we want `lib.nixos`, or rather `utils`?
- Is this a good encoding scheme (it would be a permanent choice)?
- Is this still needed after c1d7850f85eaedbe8ebe13205f90865ca1361d31?
- Is this condescending to our users (this protects you from yourself, we know better, etc.)?

I only discovered the new comment when I was almost done. I'm okay with this being closed,
but I still wanted to bring it up.

###### Related contributors

@Infinisil @maralorn @nh2 @grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80907
base-commit: d34aa25b1fd6355f27920fe243df19aa72cbc000
