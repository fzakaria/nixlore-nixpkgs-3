From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package IDs on http://hydra.cryp.to don't seem to match those from nixos.org
Date: Sun, 03 May 2015 18:50:26 +0000
Message-ID: <7679.c98522052@nixpkgs.nixlore.dev>
In-Reply-To: <7679@nixpkgs.nixlore.dev>
References: <7679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7679#issuecomment-98522052
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce these problems on my system.

My guess is that it might help to garbage collect all Haskell-related packages by running

```
nix-store --delete /nix/store/*-ghc-7.10.1
```

and to download fresh copies of everything from scratch. I can't be sure though. On my system, `stylish-haskell` works fine.
