From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixpkgs manual scope
Date: Mon, 29 May 2017 16:02:44 +0000
Message-ID: <26211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26211
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs manual is entitled "Nixpkgs Contributors Guide". Yet it contains various sections that are very relevant for people who intend to use nixpkgs without making any changes to it:

 - Language-specific development tools; I think in this case it makes sense to keep it there, as development will usually be integrated quite strongly with nixpkgs when nix is being used for development, and packaging an application for nixpkgs and setting up a nix-based development environment are very similar tasks.

- Setup documentation for end-user applications. These are scattered somewhat inconsistently around the manual. The most consistent location for these is [the package notes section](https://nixos.org/nixpkgs/manual/#chap-package-notes) — but this includes (AFAIU) maintainer-oriented info in the elm subsection too. In addition, some docs ([vim config](https://nixos.org/nixpkgs/manual/#users-guide-to-vim-pluginsaddonsbundlesscripts-in-nixpkgs), [TeXLive](https://nixos.org/nixpkgs/manual/#sec-language-texlive)) that fall under this category do not live in the Package Notes section.

- User documentation for nixpkgs as a whole, like [the configuration section](https://nixos.org/nixpkgs/manual/#chap-packageconfig).

 - Use of nixpkgs for packaging that is not intended as a contribution to nixpkgs. The [Overlays section](https://nixos.org/nixpkgs/manual/#chap-overlays) is the only one that targets this use case specifically as far as I can see, and I think it also makes sense for this to live here as it's related to the machinery in nixpkgs.

I've touched on this in some other issues previously (https://github.com/NixOS/nixpkgs/issues/22599#issuecomment-297859902, https://github.com/NixOS/nixpkgs/pull/25274#issue-224850963), but I thought it would be a good idea to have an issue to discuss this problem specifically.

tl;dr: I think there's not enough distinction between documentation for people who want to *use* nixpkgs vs people who want to *build on* nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26211
