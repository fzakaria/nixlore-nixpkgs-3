From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs: introduce `package-list.nix` and `trivialPackages` stage
Date: Thu, 22 Nov 2018 12:26:42 +0000
Message-ID: <50643.c441015240@nixpkgs.nixlore.dev>
In-Reply-To: <50643@nixpkgs.nixlore.dev>
References: <50643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50643#issuecomment-441015240
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I expect that `all-packages.nix` will stay in some form even if the current PR is adopted, so a full simplification won't happen.

For now, that's correct. Ideally, though, `all-packages.nix` should just become the "default version selector overlay". But that needs considerably more work than I managed to put in till now (I do have a branch that moves all option defaults from `all-packages.nix` to the package expressions already, though, but I'm not happy about it yet) as `all-packages.nix` has all kinds fun stuff ATM.

> I am not sure that the extra caching will be noticeable — I would expect that looking up any attribute name in the resulting attrset should end up with the same outcome as evaluation of the current `all-packages.nix`; the `mapAttrs` will need to be evaluated enough to have the list of names.

Right, but that's exactly what I don't do here. The

```
  packageList = lib.listToAttrs
    (map (path: lib.nameValuePair (baseNameOf (toString path)) path) (import ../package-list.nix));
```

bit that gets cached doesn't `map` with `callPackage`. That's the whole point. `packageList` is an attrset of paths, which is very cheap. Meanwhile, `import all-packages.nix` produces an attrset of code thunks, which, as you rightfully note, is not cheap.

The effect of this is quite noticeable already (I still need to measure carefully, but I think it was about 10% in -qa time last time I checked), even before most of `all-packages.nix` is converted.

(And that whole `map list into attrset` construction could be made into a builtin to speed up the thing even more as it wastes allocations by constantly recycling `nameValuePair`s.)

> Re: pinning: replacing a single argument name in a package is a simpler operation that doing something about two related ones.

Well, strictly speaking, there are two places now too: one for specifying the global default version, and one for overriding in `callPackage` block for each packages that wants a different one. No real change here. So, ideally, if a package wants a particular version it would specify it with the above default attrset trick instead of the `callPackage` block like now, if it does not, it simply receives a default from the "default version selector overlay" as usual.
