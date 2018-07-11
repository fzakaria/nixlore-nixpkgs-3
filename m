From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesa: free up floating point textures (patents expired), 8.1.2 -> 8.1.4
Date: Wed, 11 Jul 2018 19:13:11 +0000
Message-ID: <43378.c404279650@nixpkgs.nixlore.dev>
In-Reply-To: <43378@nixpkgs.nixlore.dev>
References: <43378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43378#issuecomment-404279650
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calling @vcunat as a package maintainer.

1. Can we remove @eduarrrd? Since this year he seems not active?

2. Also I touched:
```nix
{
  mesa_drivers =
    let mo = mesa_noglu.override {
      grsecEnabled = config.grsecurity or false;
      # enableTextureFloats = true;    <- this
    };
    in mo.drivers;
}
```
Am I right that noGL(Utils) here has the meaning non-GNU?

3. Since `grsec` seems now not working/disabled in NixOS. And grsecurity hardly would have a future with this massive lawsuits. In the nearest future `grsec` seems would not be enabled/working/used in NixOS.
Maybe we can reduce mesa_drivers to alias?
