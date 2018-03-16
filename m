From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/tests: Add check-eval.nix to run simple tests.
Date: Fri, 16 Mar 2018 13:58:10 +0000
Message-ID: <36287.c373721094@nixpkgs.nixlore.dev>
In-Reply-To: <36287@nixpkgs.nixlore.dev>
References: <36287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36287#issuecomment-373721094
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay! I committed "nixpkgs email bankruptcy" a few days ago, and only recently found [a nice way to handle it all](https://github.com/grahamc/nixos-config/commit/aef2a2c1b0ca584b2c7c04dfbbd5d2615e3448d8#diff-a3e841239bb383eb7d303633654d5c7fR94).
 
This looks like a good idea. I wonder how you came to the list of `misc` and `systems` tests. What about [all the other files](https://github.com/shlevy/nixpkgs/tree/f1eb2f35a6c06c22d5299eb39ab9ce5b88008605/lib/tests)?

I might propose cleaning up this directory and-or even making the tests automatically discoverable, like:

```
$ nix-instantiate ./lib -A _tests
```
