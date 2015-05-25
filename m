From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Emacs Packages
Date: Mon, 25 May 2015 21:51:52 +0000
Message-ID: <7986.c105324289@nixpkgs.nixlore.dev>
In-Reply-To: <7986@nixpkgs.nixlore.dev>
References: <7986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7986#issuecomment-105324289
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, looking forward to get this into `nixpkgs`. Currently merges fine with https://github.com/NixOS/nixpkgs/pull/7892 too. There are a couple of issues I noticed:

## yasnippet

```
output path ‘/nix/store/4m8pcf3s6a4krr5q76q7hgnqbb94gvv3-yasnippet-197db9f’ should have r:sha256 hash ‘1hsdf8fg1agbb8x19wygniv3s0lvli4gdh0zq122pxib6snnhlbd’, instead has ‘08xnjispslszv837fkqxhsj9sga276q7m2bmgn8rinjakk4q8ia7’
```

Hope this is not yet another case of silent package update.

## ido-completing-read+

The `+` prevents `with pkgs.emacsPackages; [ ido-completing-read+ ]`. `with pkgs.emacsPackages; [ "ido-completing-read+" ]` doesn't work either. No fault in the PR, but maybe a mangled name could be additionally provided, for convenience.

## marmalade

I'm using a couple of marmalade packages. Probably not within the scope of this PR, but mentioning for completeness
- `clojurescript-mode`
- `cljdoc`
- `hippie-expand-haskell`
- `slime-js`
