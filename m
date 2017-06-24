From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/21] Make cross compilation elegant
Date: Sat, 24 Jun 2017 00:28:30 +0000
Message-ID: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/NixOS/nixpkgs/pull/26881 has the easy cleanups of individual derivations, but there is some more complex cleanups to core infrastructure that should also be made. This PR is for them.

Because these changes are both complex, and cause huge mass rebuilds, it will take longer to get right. I might or might not might land https://github.com/NixOS/nixpkgs/pull/26799 or #25047 in the meantime,  for example. Opening now because such changes warrant much discussion.

When #26881 is merged, I'll repoint those hydra jobs at this.

###### Things done

@periklis I opened https://github.com/NixOS/nixpkgs/projects/8 as a meta-issue; also see these new TODOs below.

- Build stdenv
  - [x] Linux
  - [x] Darwin
- [x] Break up big WIP commit at the end into more readable chunks---perhaps such per-package changes can be merged separately before this PR too. If this is done carefully, the final tree hash will stay the same and we won't mass-rebuild ourselves.
- [x] Make @globin's doc fixes---see review below.
- [x] Rewrite documentation to reflect the sorts of dependencies I added, and their new names.
- [x] *optional, will still be an improvement* Pass much of cross test suite (~~besides~~ including MinGW) http://hydra.nixos.org/jobset/nixpkgs/ericson2314-cross-trunk
- [x] Put `(propagated)buildInputs` back on the `PATH` when *not* cross-compiling, to lessen potential breakage.---but I want to make sure at least the stdenv builds before I do this.
- [x] ~~Don't prune native of native, to lessen potential breakage.~~ Breakage dealt with despite this
- [x] Prevent regressions
  - overall: http://hydra.nixos.org/jobset/nixpkgs/ericson2314-staging
  - vs base branch: https://hydra.nixos.org/eval/1421052?compare=1419630 now net better, so very close!
- [x] Fix Qt derivations based on what @ttuegel said.
- [x] Clean up propagation description in documentation
- [x] Track down any more unwanted `__` (some in docs, it seems)
- [x] Add release notes for NixOS
---

CC @Dridus @matthewbauer @DavidEGrayson @bgamari

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26805
base-commit: 553fd19e679b68082329fdae40dcfb40c2f72cba
