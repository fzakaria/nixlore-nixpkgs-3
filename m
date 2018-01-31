From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Wed, 31 Jan 2018 15:30:26 +0000
Message-ID: <34387.c361967762@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-361967762
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nit while looking at this: shouldn't most of buildInputs should instead be nativeBuildInputs?

The change in behavior on hydra vs elsewhere is curious!

Do either of you have a log for the successful build? Would be interesting to see where it finds xcolor.

I can reproduce the failure to find xcolor.sty using "nix-shell -A sage --pure" and running latex on a dummy document:

```
\documentclass{article}
\usepackage{xcolor}
\begin{document}
\title{Hi}
\end{document}
```

FWIW I think failure is "right", xcolor is part of `collection-latexrecommended` which isn't included AFAICT.  Adding it fixes the dummy document above, haven't confirmed with a full sage build.
