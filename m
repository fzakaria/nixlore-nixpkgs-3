From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-parsec-ghc7.8.3-3.1.6-shared is broken on x86_64 GNU/Linux
Date: Wed, 17 Sep 2014 21:40:02 +0000
Message-ID: <4127.c55964491@nixpkgs.nixlore.dev>
In-Reply-To: <4127@nixpkgs.nixlore.dev>
References: <4127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4127#issuecomment-55964491
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages are broken in your `/nix/store`. See http://comments.gmane.org/gmane.linux.distributions.nixos/13941 for further details.

You can try running

```
nix-store --delete /nix/store/*-haskell-regex-base-*-0.93.2 /nix/store/*-haskell-regex-posix-*-0.95.2 /nix/store/*-haskell-test-framework-*-0.8.0.3 /nix/store/*-haskell-xml-*-1.3.13
```

to delete those paths from your store, but my guess is that the command won't do anything, complaining that those paths are "alive" and cannot be garbage collected. In that case, you have to `rm -rf` them manually and then call `nix-store --repair-path ...` to download fresh copies from Hydra.
