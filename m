From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A function to compose overlays?
Date: Mon, 01 Jan 2018 00:56:05 +0000
Message-ID: <33258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33258
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn’t it be useful to have a function in `lib` to compose overlays? It’s short to define, but perhaps non-trivial (given we have no types in Nix — *nb.*, I’m not sure if my definition is really correct):

```nix
{
  composeOverlays = overlays: self: super:
    lib.foldl' (lib.flip lib.extends) (lib.const super) overlays self;
}
```

It would also be more in line with what is promised in these slides: https://nbp.github.io/slides/NixCon/2017.NixpkgsOverlays/ (→ slide 25).

This way the user can define expression files that themselves are valid overlays (*not* lists of overlays) and which themselves comprise of other valid overlays.

I.e. the user can compose the overlays…

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33258
