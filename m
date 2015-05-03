From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package IDs on http://hydra.cryp.to don't seem to match those from nixos.org
Date: Sun, 03 May 2015 20:34:11 +0000
Message-ID: <7679.c98541125@nixpkgs.nixlore.dev>
In-Reply-To: <7679@nixpkgs.nixlore.dev>
References: <7679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7679#issuecomment-98541125
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did it a second time (after cleaning all up) with just

```
binary-caches = http://hydra.cryp.to/
```

And it fails with the exact same error as above ... 

Note that the downloaded line for aeson is saying:

```
*** Downloading ‘https://cache.nixos.org/nar/1aa453mrichxa3b2kg1awppcyx5xrk127hc01fm58hli2vqdmqyp.nar.xz’ to ‘/nix/store/6c00kcrprq0v7zlcsc0za2mxflxsfglx-haskell-aeson-0.8.0.2’...
```

So it seems It still uses https://cache.nixos.org for some packages. Is this expected ?

And `6c00kcrprq0v7zlcsc0za2mxflxsfglx-haskell-aeson-0.8.0.2` does not match `aeson-0.8.0.2-8d47b4c8e651ddedde5e693b4624c524` ...
