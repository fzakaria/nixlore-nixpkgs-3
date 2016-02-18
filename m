From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust support for vimPlugins.youcompleteme
Date: Thu, 18 Feb 2016 20:30:58 +0000
Message-ID: <12330.c185902837@nixpkgs.nixlore.dev>
In-Reply-To: <12330@nixpkgs.nixlore.dev>
References: <12330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12330#issuecomment-185902837
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. I applied what you suggested and now it fails with this (full output this time):

```
these derivations will be built:
  /nix/store/mk2qzhxw3n4hp83nrmlr7vzz7gaq6rws-racerd-0.1.1-fetch.drv
  /nix/store/r8ia5rjcic0xk9cr7hq0lc24q3x3hzwz-racerd-0.1.1.drv
building path(s) ‘/nix/store/c2nkfpcr40jxsc8cxy72ss5z20jypchi-racerd-0.1.1-fetch’
unpacking sources
unpacking source archive /nix/store/p2a76wsia6drq5fg9g1sw9zjkwxxy6b8-racerd-9b63607132ab7f9aa32eb85eb45707c1b8f70990-src
source root is racerd-9b63607132ab7f9aa32eb85eb45707c1b8f70990-src
setting SOURCE_DATE_EPOCH to timestamp 1455827365 of file racerd-9b63607132ab7f9aa32eb85eb45707c1b8f70990-src/tests/util/mod.rs
warning: file racerd-9b63607132ab7f9aa32eb85eb45707c1b8f70990-src/tests/util/mod.rs may be generated; SOURCE_DATE_EPOCH may be non-deterministic
installing
Fetching /tmp/nix-build-racerd-0.1.1-fetch.drv-0/racerd-9b63607132ab7f9aa32eb85eb45707c1b8f70990-src to /nix/store/c2nkfpcr40jxsc8cxy72ss5z20jypchi-racerd-0.1.1-fetch
Using rust registry from /nix/store/6azhpqqifshfa28r8alxlp09pgjj41ir-rustRegistry-2016-02-02-9312acc
    Updating git repository `https://github.com/jwilm/iron-hmac`
Unable to update https://github.com/jwilm/iron-hmac?rev=fc4ac65a6036201f49dccb44380082830e91dd7e#fc4ac65a

Caused by:
  failed to clone into: /nix/store/c2nkfpcr40jxsc8cxy72ss5z20jypchi-racerd-0.1.1-fetch/git/db/iron-hmac-3dd75e341b5782e6

Caused by:
  [12/-1] Failed to resolve address for github.com: Name or service not known
/nix/store/x4pl766z2xfzvdcagiq0fb5hxl9z8b61-stdenv/setup: line 124: showBuildStats: unbound variable
builder for ‘/nix/store/mk2qzhxw3n4hp83nrmlr7vzz7gaq6rws-racerd-0.1.1-fetch.drv’ failed with exit code 101
cannot build derivation ‘/nix/store/r8ia5rjcic0xk9cr7hq0lc24q3x3hzwz-racerd-0.1.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/r8ia5rjcic0xk9cr7hq0lc24q3x3hzwz-racerd-0.1.1.drv’ failed
```
