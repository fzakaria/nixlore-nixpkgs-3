From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc - statically linked closure-size
Date: Sat, 05 Nov 2022 07:01:04 +0000
Message-ID: <34376.c1304426235@nixpkgs.nixlore.dev>
In-Reply-To: <34376@nixpkgs.nixlore.dev>
References: <34376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34376#issuecomment-1304426235
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the cabal issue, looks like there's a 3-week-old PR to add package info without paths. Maybe some nix Haskellers would want to have a look? https://github.com/haskell/cabal/pull/8534

----

I see a large closure size locally:
```
$ nix path-info -S $(which pandoc)
/nix/store/w63pgjhzgk0bnizszkdbr6qid7a1aiq1-pandoc-2.17.1.1	5047408816
```
but https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.pandoc.x86_64-linux#tabs-charts shows a closure size of only 223MiB. Am I measuring incorrectly?


downstream: https://github.com/NixOS/nixpkgs/pull/199442, https://github.com/EmaApps/emanote/issues/295
