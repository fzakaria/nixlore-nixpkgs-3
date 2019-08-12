From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: curl overrides are discarded when pulled in via fetchpatch, but overrideAttrs are not
Date: Mon, 12 Aug 2019 00:25:20 +0000
Message-ID: <66499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66499
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this blocker problem currently for `musl` builds in [static-haskell-nix](https://github.com/nh2/static-haskell-nix/):

When I override `curl` in an overlay, while also adding a `fetchpatch` to the proper `libdrm/default.nix`, then the the fetchpatch causes `curl` to build and fail with linker error.

That is because while it does build the curl from my overlay, it seems to ignore  what I've given in `.override` (e.g. I give `gssSupport = false`, but inside e.g. `configurePhase` it's still `true` again).

I basically do in my overlay

```nix
{
  curl = (previous.curl.override { gssSupport = false; }).overrideAttrs (old: {
    makeFlags = ["V=1"];
  });
}
```

and observe that the `V=1` is in effect, but the `gssSupport = false` is not.

(I see that in `nix show-derivation` on the `.drv`.)

What's going on here?

---

cc from IRC: @matthewbauer @Ericson2314 @dtzWill @cleverca22 

##### Environment

commit bc94dcf500286495e3c478a9f9322debc94c4304

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66499
