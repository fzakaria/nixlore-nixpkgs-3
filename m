From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Mon, 02 May 2016 04:31:42 +0000
Message-ID: <15095.c216103569@nixpkgs.nixlore.dev>
In-Reply-To: <15095@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#issuecomment-216103569
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan Nice write up! To recap what I said on IRC, I think the second option is better on the merits that `.override` and `.extend` represent mock-imperative mock-mutating idioms, so "state" should be preserved.

I think the second option could also be rewritten to look like this. I believe the single occurence of `auto //` will make it more efficient, and I removed `composeExtensions` because I still find it a bit extraneous.

``` nix
let # for colors
callRecPackagesWith = autoArgs: fn: origArgs:
  let
    f = if builtins.isFunction fn then fn else import fn;
    auto = builtins.intersectAttrs (builtins.functionArgs f) autoArgs;
    go = rattrs: args:
      lib.fix (self:
        rattrs ((f args) self)
          // { override = newArgs: go extensions (args // newArgs); }
          // { extend = newRattrs: go (lib.extend newRattrs rattrs) args; }
    );
  in go (self: {}) (auto // origArgs);
```

One remaining question is, should each `self: super: {}` overrrider also take additional arguments like the inital call package, so we have some sort of callpackaging reader monad at each override? That probably makes no sense so I'll try to write it :).
