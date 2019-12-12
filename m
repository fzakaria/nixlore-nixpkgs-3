From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LaTeX cards in Anki render blank
Date: Thu, 12 Dec 2019 23:46:39 +0000
Message-ID: <59091.c565237994@nixpkgs.nixlore.dev>
In-Reply-To: <59091@nixpkgs.nixlore.dev>
References: <59091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59091#issuecomment-565237994
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on [my package for uberwriter](https://github.com/sternenseemann/nixpkgs/blob/uberwriter-second-attempt/pkgs/applications/editors/uberwriter/default.nix) I ran into this issue as well (it uses `dvipng` to generate previews of LaTeX formulas).

I can reproduce the issue using `test.tex` both using `scheme-medium` and `scheme-full` in an `--pure` `nix-shell`.

I'm not really sure this is purely an issue of system configuration because of this error:

```
warning: kpathsea: configuration file texmf.cnf not found in these directories ...
```

What goes wrong that kpathsea doesn't find its own config file?

Additionally if it purely was an issue of system configuration, then this means that packages using `dvipng` internally like `anki` and `uberwriter` would just randomly not work without the user being able to know why.

The provided configuration snippet from @maxkrieger didn't fix the issue for me.

Could this be related to the `texlive` search path?
