From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: fix kernel override logic
Date: Thu, 27 Oct 2016 23:24:25 +0000
Message-ID: <19855.c256797716@nixpkgs.nixlore.dev>
In-Reply-To: <19855@nixpkgs.nixlore.dev>
References: <19855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19855#issuecomment-256797716
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm @tk-ecotelecom Ah, at least part of this makes perfect sense to me. When using `.override` on a "vanilla" kernel, that clobbers any previously specified `kernelPatches`, which is why I do this in the `apply`:
```
     apply = kernelPackages: kernelPackages.extend (self: super: {
        kernel = super.kernel.override {
          kernelPatches = super.kernel.kernelPatches ++ kernelPatches; # <======
        };
      });
```
If I don't do that, the user will lose their `kernelPatches` specified in e.g. `packageOverrides` (the same thing applies to any kernels specified in `all-packages.nix` that use the `.override` mechanism to add patches).

The case where it breaks is with kernel packages like the grsecurity one because they unconditionally add their corresponding `kernelPatches`, so the aforementioned NixOS option ends up duplicating them.

One solution, and the one I think we ought to go with, would be to make the "oddball" kernels follow the example of the "vanilla" ones -- that is, `.override { kernelPatches = ...; }` should clobber the patches, and the user would thread through the original package's patches if they wanted additional patches (e.g. `grsec.override { kernelPatches = super.grsec.kernelPatches ++ [ ... ]; }`).

How does that sound?
