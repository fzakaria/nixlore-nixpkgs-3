From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinxcontrib-tikz: init at 0.4.6
Date: Mon, 15 Apr 2019 06:34:11 +0000
Message-ID: <57583.c483125044@nixpkgs.nixlore.dev>
In-Reply-To: <57583@nixpkgs.nixlore.dev>
References: <57583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57583#issuecomment-483125044
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You get a checkout of the source code and look for all places where a texlive binary is called, let's say the code is `Popen('pdflatex')`. You replace this by `Popen('@texlive@/bin/pdflatex')`. Then you save the diff as e.g. `binary-paths.patch` and add
```
patches = [
  (substituteAll {
    src = ./binary-paths.patch;
    inherit texlive pdf2svg;
  })
];
```
