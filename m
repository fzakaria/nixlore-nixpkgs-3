From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta priority is ignored
Date: Mon, 24 Jul 2023 12:35:47 +0000
Message-ID: <7425.c1647830996@nixpkgs.nixlore.dev>
In-Reply-To: <7425@nixpkgs.nixlore.dev>
References: <7425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7425#issuecomment-1647830996
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [addMetaAttrs](https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/lib/meta.nix#L16) and its friends lowPrio/hiPrio doesn't use overrideAttrs, I'm not sure if they should.

I am using home-manager, and the current implementation of [`addMetaAttrs`](https://github.com/NixOS/nixpkgs/blob/7abd12618d005146c9544e692c48a9eca69e252c/lib/meta.nix#L15) and friends (e.g. [`setPrio`](https://github.com/NixOS/nixpkgs/blob/7abd12618d005146c9544e692c48a9eca69e252c/lib/meta.nix#L50C3-L50C10)) does **not** work for me. The home generation goes through without error, but the linked binary is wrong (due to the wrong priority).

On the other hand, `overrideAttrs` does work:

```nix
{ ## home.nix excerpt
  home.packages = with pkgs; [
    ## ...
    (inetutils.overrideAttrs (prev: {
      meta = lib.recursiveUpdate prev.meta {
        priority = 7;  ## default = 5, util-linux = 6
      };
    }))
  ];
}
```

I don't understand why. Maybe one should really use `overrideAttrs`?
