From: "rmanne" <rmanne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen tearing with DRI3 enabled on Intel
Date: Sun, 14 Mar 2021 19:42:49 +0000
Message-ID: <19231.c798967344@nixpkgs.nixlore.dev>
In-Reply-To: <19231@nixpkgs.nixlore.dev>
References: <19231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19231#issuecomment-798967344
X-GitHub-Login: rmanne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While just enabling picom (even with `vSync=true`) didn't work on its own for me, for some reason, some combination of these settings DID stop screen tearing for me:
```
  services.picom = {
    enable = true;
    vSync = true;
    backend = "xr_glx_hybrid";
    settings = {
      glx-no-stencil = true;
      glx-no-rebind-pixmap = true;
      unredir-if-possible = true;
      xrender-sync-fence = true;
    };
  };
```

I think the key here was `backend = "xr_glx_hybrid"`. No other backend got rid of the screen tearing for me. I'm not sure if the extra options under settings matter. I don't know why this made the difference.

EDIT: to clarify, this is with modesetting. With intel + TearFree, there's no tearing, but with modesetting, picom+xr_glx_hybrid is the only way I found to avoid tearing.
