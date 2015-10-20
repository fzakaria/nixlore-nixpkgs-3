From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spurious downloads/NixOS manual rebuilds during rebuild-switch on trivial changes
Date: Tue, 20 Oct 2015 03:02:47 +0000
Message-ID: <10490.c149413809@nixpkgs.nixlore.dev>
In-Reply-To: <10490@nixpkgs.nixlore.dev>
References: <10490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10490#issuecomment-149413809
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of this is that the git hash is picked up by the manual., which really only makes sense on https://nixos.org/nixos/manual/; probably it should be disabled by default and then enabled in [buildFromConfig](https://github.com/NixOS/nixpkgs/blob/788800e437c4a0a25d95e217540bded68804b25e/nixos/release.nix#L84).
In the meantime, I have worked around it on my system with

```
  system.nixosVersionSuffix = "undefined";
```

which will build the manual once and stop further rebuilds.
