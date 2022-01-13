From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin 8.5.4 no longer available from mirrors
Date: Thu, 13 Jan 2022 02:43:36 +0000
Message-ID: <68546.c1011708293@nixpkgs.nixlore.dev>
In-Reply-To: <68546@nixpkgs.nixlore.dev>
References: <68546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68546#issuecomment-1011708293
X-GitHub-Login: msm-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timoleistner and for anyone else stumbling upon this issue (like I did).

Why this happens: download URL for tor browser is hardcoded in nixpkgs. In unstable it's updated pretty frequently, but can get out of date for stable channels. And tor browser people aggresively remove their outdated releases (for good reasons).

To fix this, I've created (my first) overlay `tor-browser-fixup.nix`:

```nix
self: super:
{
  tor-browser-bundle-bin = super.tor-browser-bundle-bin.overrideAttrs (old: {
    src = super.fetchurl {
        urls = [
            "https://dist.torproject.org/torbrowser/11.0.4/tor-browser-linux64-11.0.4_en-US.tar.xz"
            "https://tor.eff.org/dist/torbrowser/11.0.4/tor-browser-linux64-11.0.4_en-US.tar.xz"
        ];
        sha256 = "0pz1v5ig031wgnq3191ja08a4brdrbzziqnkpcrlra1wcdnzv985";
    };
  });
}
```

I just copied the most recent URLs and hash from https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix (but you can use any version you like).

Use this as an overlay (see also: https://nixos.wiki/wiki/Overlays). In my case this means adding this to my main `flake.nix`:

```
nixpkgs.overlays = [
  (import ./tor-browser-fixup.nix)
];
``` 

And you should be able to use tor-browser.
