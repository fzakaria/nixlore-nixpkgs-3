From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erlang: Build error caused by unrelated changes to `buildRubyGem`
Date: Wed, 21 Mar 2018 16:34:35 +0000
Message-ID: <36853.c375008357@nixpkgs.nixlore.dev>
In-Reply-To: <36853@nixpkgs.nixlore.dev>
References: <36853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36853#issuecomment-375008357
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright so I got it.  Short version: it's builders that haven't updated to use fixed `/bin/sh`.  Good call folks :).

Longer version:
Looking at success/fail builds on Hydra, the corresponding erlang builds used are these:

* good: `/nix/store/pxxiimf801v5hf3fxf5k12ygf54p1z28-erlang-19.3.6.4`
* bad: `/nix/store/m8ylg6j3hb8npqc908hqavw53mhr338v-erlang-19.3.6.4`

diff'ing with:
```console
$ diff -u <(nix log /nix/store/pxxiimf801v5hf3fxf5k12ygf54p1z28-erlang-19.3.6.4) <(nix log /nix/store/m8ylg6j3hb8npqc908hqavw53mhr338v-erlang-19.3.6.4)
```
Produces this: https://gist.github.com/dtzWill/d4cad2e4f8087699383f169e5681fdaa

In particular:

https://gist.github.com/dtzWill/d4cad2e4f8087699383f169e5681fdaa#file-good-vs-bad-diff-L114-L124

Lacking support for "command" corresponds to needing to update to use fixed sh :).
