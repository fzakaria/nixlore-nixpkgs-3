From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3[7,8]Packages.scipy fails to build on master
Date: Tue, 21 Apr 2020 15:44:11 +0000
Message-ID: <85637.c617256272@nixpkgs.nixlore.dev>
In-Reply-To: <85637@nixpkgs.nixlore.dev>
References: <85637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85637#issuecomment-617256272
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having a problem with `python37Packages.numpy` on Darwin that looks like this.  Except I bisected it to 1c8aba83340be3713f68410d1d273a8b15e7e007 "treewide: use blas and lapack" .  I can build the same config fine on NixOS.

```
git checkout 1c8aba83340be3713f68410d1d273a8b15e7e007
nix-build . -A python37Packages.numpy
```


 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.2.0, macOS 10.15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixpkgs-20.09pre221715.5f814bf9cc4"`
 - channels(jfelice): `"darwin"`
 - nixpkgs: `/Users/jfelice/src/dotfiles/nixpkgs`
