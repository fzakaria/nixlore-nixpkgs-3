From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passt: enable structuredAttrs
Date: Sat, 26 Dec 2026 17:26:32 +0000
Message-ID: <607344.c8098960005@nixpkgs.nixlore.dev>
In-Reply-To: <607344@nixpkgs.nixlore.dev>
References: <607344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607344#issuecomment-8098960005
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understand, it is just to make sure we don't introduce further failures. Sometimes a small change can break in very unexpected way and using `nixpkgs-review-gha` is one way to prevent this.

But if the CA hashes are identical, there should not even be a "small" change.
There are sometimes false negatives (CA hash change for things like paths that are functionally the same), in which case I do a deeper dive, but if we can't trust identical CA hashes then nix has a bigger problem.

Most of my PRs for similar changes target staging because of the large number of rebuilds so then running a full nixpkgs-review is borderline impractical (even via gha). Maybe I should write a small tool that can allow reviewers to reproduce my CA results quickly instead, although I generally haven't had problems getting this style of PR merged with my current reasoning.
