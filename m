From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Wed, 16 Jul 2025 19:30:45 +0000
Message-ID: <8567.c3080011802@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-3080011802
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fun!

I'm inclined to:

-   Make [the trick I'm pulling with `NIX_PREFETCH_GIT_CHECKOUT_HOOK` in my Nix/Git CI tests](https://github.com/me-and/nix-git-ci/blob/e031c19db5c79b7488ce4e3c787cc4de46acf7ed/git.nix#L198) into a hook that's more readily exposed and usable.

    That would effectively provide a space to run arbitrary code after checking out the repository, but before removing the `.git` directory or computing the FOD hash. That would cover all the use cases I'm aware of for `leaveDotGit`.

-   Add a deprecation warning to any calls to `fetchgit` that set `leaveDotGit = true`.  *Hopefully* anyone who relies on `leaveDotGit` for a step that happens after the FOD calculation will see that and be able to rewrite their derivations to use the new hook.

-   Assuming nobody comes up with a use case for `leaveDotGit` that can't be handled with the new hook, replace the deprecation warning with an error after a release or two.

The obvious alternative would be to find a way to make the `.git` directory deterministic, but that's clearly a difficult problem. Even if we were to solve it now, FOD hashes would still need updating when the contents of the `.git` directory change (e.g. as happened in #372784 with Git v2.48). I could also believe we'd need to do more significant work to restore determinism when there are bigger changes, e.g. some of those [currently planned for Git v3.0](https://github.com/gitster/git/blob/master/Documentation/BreakingChanges.adoc#git-30).

I'll add this to my to-do list, but that definitely shouldn't stop anyone else who wants to work on this problem from doing so; my to-do list is long and my time is sadly finite...
