From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: allow dependencies for python scripts
Date: Tue, 19 Feb 2019 18:31:01 +0000
Message-ID: <55933.c465253788@nixpkgs.nixlore.dev>
In-Reply-To: <55933@nixpkgs.nixlore.dev>
References: <55933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55933#issuecomment-465253788
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romildo I think this is a step in the right direction. If you could submit this as PR, I would gladly review it.

As for this PR, I'm not yet convinced that this is the best solution. We are looking to fix not only pygmentex here, but few others. We already have a mature infrastructure for providing wrappers for scripted languages (commonly engaged via `buildPythonApplication`, `buildPerlPackage`, etc.), it would be undesirable to duplicate that logic in already quite complicated `texlive.combine`. For instance we would want to extend this implementation to correctly handle dependencies of our dependencies (e.g. [allegedly `pygments` can import from `docutils` at runtime](https://github.com/NixOS/nixpkgs/blob/3e3e3918f228a3a30cd216ba0572b18c12bca401/pkgs/development/python-modules/Pygments/default.nix#L16)). It seems like we also need support Perl in our solution. I think it would be nice to look for a solution that can handle these tasks gracefully before we go ahead with this.

> * the `pygmentex` package is not the one provided with texlive

Is this because you fetch src from your repo, so the source differs? What is the downside of that?
