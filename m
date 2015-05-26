From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: fix doc-view-mode; add support for acl, gpm and aspell (flyspell-mode)
Date: Tue, 26 May 2015 01:55:06 +0000
Message-ID: <7892.c105357768@nixpkgs.nixlore.dev>
In-Reply-To: <7892@nixpkgs.nixlore.dev>
References: <7892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7892#issuecomment-105357768
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a thing that would go well with those changes would be to separate out things that only need to update site-lisp, such that various overrides would result in minimal recompilation

All these things can go in `emacsWithPackages` instead. That expression merely wraps the already-compiled emacs. `emacsWithPackages` still picks up packages from profiles, so `emacsWithPackages [] == emacs`.
