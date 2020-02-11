From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellFor: Refactor for consistency and cross
Date: Tue, 11 Feb 2020 15:51:40 +0000
Message-ID: <76349.c584703160@nixpkgs.nixlore.dev>
In-Reply-To: <76349@nixpkgs.nixlore.dev>
References: <76349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76349#issuecomment-584703160
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jmininger @Ericson2314 

FYI: In `make-package-set.nix`, the comments for `shellFor` still mention using `withHoogle`, and the function itself still takes a `withHoogle` argument, although it never uses it.

I had some code using `shellFor` that silently stopped producing a hoogle database and it took me awhile to figure out what was going on.  Switching to `envFun` did the trick.  Thanks.
