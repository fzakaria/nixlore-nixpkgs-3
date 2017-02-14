From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: support Haskell Program Coverage (HPC)
Date: Tue, 14 Feb 2017 19:04:22 +0000
Message-ID: <22797.c279802608@nixpkgs.nixlore.dev>
In-Reply-To: <22797@nixpkgs.nixlore.dev>
References: <22797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22797#issuecomment-279802608
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok that makes sense. It turns out you need at least GHC-7.10 for the `--enable-coverage` flag. So I've settled on:

```nix
(optionalString (versionAtLeast ghc.version "7.10") (enableFeature doCoverage "coverage"))
```
