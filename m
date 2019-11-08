From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packaging request: texlab
Date: Fri, 08 Nov 2019 15:38:20 +0000
Message-ID: <67934.c551875546@nixpkgs.nixlore.dev>
In-Reply-To: <67934@nixpkgs.nixlore.dev>
References: <67934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67934#issuecomment-551875546
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I was able to build the package with nix-shell in a non sandboxed environment, but trying to build in `nix-shell <nixpkgs> --pure -A texlab` or with `nix-build <nixpkgs> -A texlab` fails.
```
error: couldn't read src/citeproc/js/dist/citeproc.js: No such file or directory (os error 2)
 --> src/citeproc/mod.rs:8:23
  |
8 | const JS_CODE: &str = include_str!("js/dist/citeproc.js");
  |                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: aborting due to previous error

error: could not compile `texlab`.
```
It looks like `build.rs` fails to create a dist package of citeproc in the sandboxed environment. I'll keep looking into this.

See https://github.com/MetaDark/nixpkgs/commit/421461aaa38f0aa135c2bcf0f832c48d3e786c5a
