From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _module.args.name gets merged on assignment
Date: Thu, 02 Jun 2022 18:22:30 +0000
Message-ID: <53458.c1145176490@nixpkgs.nixlore.dev>
In-Reply-To: <53458@nixpkgs.nixlore.dev>
References: <53458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53458#issuecomment-1145176490
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




> Right now we place utility functions into _module.args.utils, and this happens across several modules (split across several git repositories, even).

This is asking for trouble. Logic is better represented by either 
1. submodules that compute (e.g. `mkOption { readOnly = true; ... }`), or
2. library expressions that you can import as usual

The latter is easiest to test.

> Could we perhaps change to a submodule with freeformType undefined,

We'll want to set its freeformType to `lazyAttrsOf raw` though, as `_module.args` has always been open for extension like that. The point of freeformType is that it doesn't prevent the improvement of types.
Since https://github.com/NixOS/nixpkgs/pull/156533, you don't even have to specify that you're type-merging with the `_module.args` submodule anymore, so you'd be able to say directly: `_module.args.foo = mkOption { }`.
