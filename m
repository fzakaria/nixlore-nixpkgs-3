From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Cross-Compiler doesn't build
Date: Mon, 16 Sep 2019 15:35:39 +0000
Message-ID: <68804.c531832115@nixpkgs.nixlore.dev>
In-Reply-To: <68804@nixpkgs.nixlore.dev>
References: <68804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68804#issuecomment-531832115
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how cargo works, but are you sure you can't just use the native cargo here? I think it should just let you specify a custom rustc. Otherwise I don't think you want to run Cargo on your target system.

These should be working though:

```
    nix-build -A pkgsCross.armv7l-hf-multiplatform.buildPackages.rustc
    nix-build -A pkgsCross.mingw32.buildPackages.rustc
    nix-build -A pkgsCross.mingwW64.buildPackages.rustc
```
