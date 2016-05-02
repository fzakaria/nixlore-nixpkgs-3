From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Mon, 02 May 2016 04:55:38 +0000
Message-ID: <15095.c216105091@nixpkgs.nixlore.dev>
In-Reply-To: <15095@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#issuecomment-216105091
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, perhaps it is easier to first envision with `lib.composeExtensions` --- I've had the enormous benefit of the second draft however :).

Ok here it is:

Also, I think it's easier to just use `{ foo, bar, ... }: ...` than this intersection bussiness.

``` nix
let # for colors
# autoArgs, origArgs, args : { b }
# fn : { b } -> self @ { a } -> { a } 
# newReaderRattrs : { b } -> self @ { a } -> super @ { a } -> { a }
# returns : { a }
callRecPackagesWith = autoArgs: fn: origArgs:
  let
    f = if builtins.isFunction fn then fn else import fn;
    go = readerRattrs: args:
      lib.fix (self:
        readerRattrs args self
          // { override = newArgs: go readerRattrs (args // newArgs); }
          // { extend = newReaderRattrs: go
                 (params: lib.extend (newReaderRattrs params) (rattrs params))
                 args;
             }
    );
  in go f (autoArgs // origArgs);
```

Note that now `autoArgs` and `origArgs` are treated exactly the same.
