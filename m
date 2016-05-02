From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Mon, 02 May 2016 05:10:57 +0000
Message-ID: <15095.c216106143@nixpkgs.nixlore.dev>
In-Reply-To: <15095@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#issuecomment-216106143
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, with the intersection stuff its

``` nix
let # for colors
# autoArgs, origArgs, args : { b }
# fn : { b } -> self @ { a } -> { a } 
# newReaderRattrs : { b } -> self @ { a } -> super @ { a } -> { a }
# returns : { a }
callRecPackagesWith = autoArgs: fn: origArgs:
  let
    f = if builtins.isFunction fn then fn else import fn;
    auto = f: builtins.intersectAttrs (builtins.functionArgs f) autoArgs;
    app = f: args: f (auto f autoArgs // args);
    go = readerRattrs: args:
      lib.fix (self:
        readerRattrs args self
          // { override = newArgs: go readerRattrs (args // newArgs); }
          // { extend = newReaderRattrs: go
                 (params: lib.extend (app newReaderRattrs params) (rattrs params))
                 args;
             }
    );
  in go (app f) origArgs;
```

not as bad as I thought. The semantics is that the auto args grow and shrink to fit, but the original function and all overriders must take the manual args.
