From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `intero` is broken: `stack` cannot run `intero`
Date: Wed, 04 Jan 2017 01:22:27 +0000
Message-ID: <21495.c270272437@nixpkgs.nixlore.dev>
In-Reply-To: <21495@nixpkgs.nixlore.dev>
References: <21495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21495#issuecomment-270272437
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggested action items:
1. document (where?) that the nix-controlled way to use `intero` is to have:
  - `nix: enable: false`
  - `system-ghc: true`
  - add `intero` into the list of haskell dependencies of the project being developed
2. add a test case, loosely based on an intero-providing `shell.nix` and the following shell snippet (the idea is that `shell.nix` ought to be exactly enough to provide a pre-installed, immediately available `intero` executable for emacs:
```
#!/bin/sh

emacs --batch --no-init \
--eval '(load-library "intero")' \
--eval '(message "intero: %s" (intero-installed-p))'
```
