From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Depending on a lisp package in lispPackages doesn't make the package's asd files available to ASDF
Date: Thu, 22 Feb 2018 08:23:03 +0000
Message-ID: <35306.c367601849@nixpkgs.nixlore.dev>
In-Reply-To: <35306@nixpkgs.nixlore.dev>
References: <35306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35306#issuecomment-367601849
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are three questions here, I guess. The motivation for the chage was provided by upstream 

1. How to get stuff working in the current state. 
```
common-lisp.sh --eval '(require :asdf)' --eval '(asdf:load-system :fset)'
```
or
. 
```
cl-wrapper.sh sbcl --eval '(require :asdf)' --eval '(asdf:load-system :fset)'
```
(these two are basically the same command).

2. At what level should that be wrapped and how the result should look like. I am not sure; I am mixing my use of unwrapped SBCL with QuickLisp or other solutions, and the use of lispPackages; but maybe it is time to create `lispPackages.sbcl` with a wrapper `cl-wrapper.sh ${pkgs.sbcl}/bin/sbcl "$@"`.

3. Where, when and how that should be documented. Well, descibing a Common Lisp wrapper without describing `lispPackages` seems strange, and it always feels like the interface is going to change significantly any moment…
