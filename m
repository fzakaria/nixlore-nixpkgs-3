From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Mon, 02 May 2016 04:40:28 +0000
Message-ID: <15095.c216104142@nixpkgs.nixlore.dev>
In-Reply-To: <15095@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#issuecomment-216104142
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 

Ah, I don't know why my brain keeps going down the `lib.composeExtensions` route -- I somehow find that easier to reason about, until I work through the alternative -- and then former looks complicated and the latter looks simple :).

Anyway, I had to tweak your code just a bit, but yes, I think that's better:

``` nix
  let # for colors
  callRecPackagesWith = autoArgs: fn: origArgs:
    let
      f = if builtins.isFunction fn then fn else import fn;
      auto = builtins.intersectAttrs (builtins.functionArgs f) autoArgs;
      go = rattrs: args:
        lib.fix (self:
          rattrs ((f args) self)
            // { override = newArgs: go rattrs (args // newArgs); }
            // { extend = newRattrs: go (lib.extends newRattrs rattrs) args; }
      );
    in go (self: self) (auto // origArgs);
```

> One remaining question is, should each self: super: {} overrrider also take additional arguments like the inital call package, so we have some sort of callpackaging reader monad at each override? That probably makes no sense so I'll try to write it :).

Hehe, yeah, I might need to see an example :).
