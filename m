From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] gnuradio: 3.7.13.4 -> 3.7.14.0 & more
Date: Sat, 23 May 2020 15:36:46 +0000
Message-ID: <84401.c633077986@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401#issuecomment-633077986
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar I really like some of the improvements in this PR.
>
> What do you think about reducing the scope a little bit? For example, if 3.8 isn't really ready yet, we don't necessarily need to introduce it (and fixing more things is easier, as there's less code).

Thanks for the encouragement @flokli . I agree it's a good idea, I was putting it all together in a single PR because I was in a sprint. If I'll split this, I hope it'll be OK to ping you in each such PR for your review.

As a start, I need your help with https://github.com/NixOS/nixpkgs/pull/84243 :pray: - it's an optional dependency of GNURadio 3.7. Here is a rough plan of the split PRs I'd like to send next. Feel free to comment this if you think further splitting is needed.

#### PR 1

After that, I'll write a PR that will do nothing besides formatting the inputs and the arguments of the current `gnuradio/default.nix` as in https://github.com/NixOS/nixpkgs/pull/84401/commits/1dba7ee25c47f8a070abb14e2b34cd82b8fef8c9 . The idea is, that it should be super easy to review it and merge it quickly by observing that the formatting didn't change anything from Nix' point of view, meaning `nix-build -A gnuradio` will just pull the derivation from cache.nixos.org as if nothing has changed. After that, the diffs of the future PRs will be easier to review.

#### Note

You should note, that today, in current master, GNUradio's frontend is essentially broken - see https://github.com/NixOS/nixpkgs/issues/87510 so don't get the impression that the near PRs will fix it - the problem is in the wrapper and it should be taken care of only when the plugins and many other changes will be sorted out.

#### PR 2

A dumb version bump: gnuradio: 3.7.13.4 -> 3.7.14.0 as in https://github.com/NixOS/nixpkgs/pull/84401/commits/92dadf5528d93ebb053933d75e3a0c46c49554d4 + checking with `nixpkgs-review` that all dependent packages still build with this update.

#### Further PRs

Let's talk more after these 2 PRs will be completed. I'll close this PR in the meantime, though it's still good as a reference.
