From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeXLive pygmentex package has a Python 2 script that does not work
Date: Sat, 12 Mar 2016 13:24:00 +0000
Message-ID: <10885.c195742211@nixpkgs.nixlore.dev>
In-Reply-To: <10885@nixpkgs.nixlore.dev>
References: <10885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10885#issuecomment-195742211
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works! It can be tested by downloading the example document from the distribution on [CTAN](https://www.ctan.org/pkg/pygmentex), unzipping the downloaded files, removing the Python script and the LaTeX style class, and than compiling `demo.tex`:

```
$ pdflatex demo
$ pygmentex.py demo.snippets
$ pdflatex demo
$ pdflatex demo
```

The result is [`demo.pdf`](https://github.com/NixOS/nixpkgs/files/170417/demo.pdf), with many examples of code listings typeset by Pygments.
