From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 2.4.1 -> 2.5.0
Date: Sun, 27 Oct 2019 05:25:48 +0000
Message-ID: <72059.c546663280@nixpkgs.nixlore.dev>
In-Reply-To: <72059@nixpkgs.nixlore.dev>
References: <72059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72059#issuecomment-546663280
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `x86_64-linux` build always fails on ofborg.

Usually only the test was failing. This time it's the build fails on the tests that somehow are sensitive to a warning:
```
builtins.DeprecationWarning: The usage of `cmp` is deprecated and will be removed on or after 2021-06-01.  Please use `eq` and `order` instead.
```

This is not an issue for aarch64 because there we don't run tests:
https://github.com/NixOS/nixpkgs/blob/7edc64b63394d169ec9b9b2351c9b0f82f84e675/pkgs/development/python-modules/buildbot/default.nix#L81-L82
