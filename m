From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texFunctions.runLatex {} fails to invoke pdflatex
Date: Tue, 08 Mar 2016 10:37:49 +0000
Message-ID: <13732.c193715372@nixpkgs.nixlore.dev>
In-Reply-To: <13732@nixpkgs.nixlore.dev>
References: <13732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13732#issuecomment-193715372
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the new `texlive` is relatively granular &ndash; `scheme-basic` doesn't contain stuff like beamer. You can pass more packages like this:

``` nix
runLaTeX {
  texPackages = { inherit (texlive) beamer; };
  # ...
}
```
