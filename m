From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compilation of clang (or llvmPackages*.tools) fails to evaluate
Date: Tue, 30 Oct 2018 18:07:46 +0000
Message-ID: <49475.c434410164@nixpkgs.nixlore.dev>
In-Reply-To: <49475@nixpkgs.nixlore.dev>
References: <49475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49475#issuecomment-434410164
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This somehow made it to 18.09 as well? :(

To see it non-broken, you'll have to use 18.03 which is before the nice pkgsCross bits, so something like:

```
$ nix build -f channel:nixos-18.03 --arg crossSystem '{config="x86_64-unknown-linux-musl";}' clang
```
