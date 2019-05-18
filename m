From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot override zlib with .extend overlay
Date: Sat, 18 May 2019 17:48:37 +0000
Message-ID: <61682.c493694815@nixpkgs.nixlore.dev>
In-Reply-To: <61682@nixpkgs.nixlore.dev>
References: <61682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61682#issuecomment-493694815
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tilpner found the reason:

`bootstrap-stage4` of `pkgs/stdenv/linux/default.nix` sets `zlib` and a few others:

https://github.com/NixOS/nixpkgs/blob/96e513df82579114bb95f899d7dae7b8eefb9219/pkgs/stdenv/linux/default.nix#L279

And over in `stage.nix` we have:

https://github.com/NixOS/nixpkgs/blob/96e513df82579114bb95f899d7dae7b8eefb9219/pkgs/top-level/stage.nix#L230-L244

Here `stdenvOverrides` is applied _last_:

```nix
  # The complete chain of package set builders, applied from top to bottom.
  # stdenvOverlays must be last as it brings package forward from the
  # previous bootstrapping phases which have already been overlayed.
  toFix = lib.foldl' (lib.flip lib.extends) (self: {}) ([
    # ...
  ] ++ overlays ++ [ stdenvOverrides ]);
```

I think this means that none of `gettext gnum4 bison gmp perl texinfo zlib linuxHeaders` are overridable.
