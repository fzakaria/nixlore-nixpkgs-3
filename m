From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build emacs from source
Date: Sun, 21 Oct 2018 22:33:29 +0000
Message-ID: <48802.c431710079@nixpkgs.nixlore.dev>
In-Reply-To: <48802@nixpkgs.nixlore.dev>
References: <48802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48802#issuecomment-431710079
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default Emacs is built from a release tarball where autogen.sh has already been run. We provide an option called ```srcRepo``` that will allow you to build directly from Git like so:
```
nix-shell -E '(import <nixpkgs> {}).emacs.override { srcRepo = true; }'
```
