From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Properly deprecate types.string
Date: Thu, 08 Aug 2019 21:26:06 +0000
Message-ID: <66346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

For almost 6 (!) years now, `types.string` has been marked as deprecated in the comment above its definition. People keep using this type regardless, and it's getting annoying while reviewing PRs to constantly have to remind people to not use it.

This PR does following things:
- Remove all usages of `types.string` in nixpkgs and replace them with a more appropriate type
- Make `types.string` emit a warning upon use

The mass replacement was done all manually, because I needed to decide what the replacement type should be. This was either
- `types.str` when merging doesn't make sense (e.g. `user` options)
- `types.separatedString " "` if its an option representing command line arguments (ideally it should be `listOf str` for new modules)
- `types.lines` if it's a line-based configuration format (where joining with newlines makes sense)
- `types.str` if it's a different configuration format where concatenation doesn't work

Ping @Profpatsch @rycee @aanderse @danbst 

###### Things done

I have **not** tested any of the modules. While there's a very low chance of any of these changes breaking anything, I might have made a mistake somewhere. A double-check would therefore be good. 

- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66346
base-commit: 69d58ee24506e2b3b5aff347ae3b0791110340ec
