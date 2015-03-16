From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Module system improvements
Date: Mon, 16 Mar 2015 21:41:48 +0000
Message-ID: <6794.c81954445@nixpkgs.nixlore.dev>
In-Reply-To: <6794@nixpkgs.nixlore.dev>
References: <6794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6794#issuecomment-81954445
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module system test cases can be tested by using the following command:

```
$ nix-build ./pkgs/top-level/release.nix -A lib.tests --no-out-link
```

which prints the following:

```
these derivations will be built:
  /nix/store/1cy0mxcnriwi6mam565v8k8j6d62lfmh-nixpkgs-lib-tests.drv
building path(s) ‘/nix/store/vm40zm9mb8019y18ggrly32lfrg2rlsw-nixpkgs-lib-tests’
====== module tests ======
31 Pass
0 Fail
/nix/store/vm40zm9mb8019y18ggrly32lfrg2rlsw-nixpkgs-lib-tests
```
