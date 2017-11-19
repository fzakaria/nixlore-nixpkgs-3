From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Sun, 19 Nov 2017 11:54:20 +0000
Message-ID: <31150.rc151862338@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.bf70097af228@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.bf70097af228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r151862338
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/defaultCrateOverrides.nix b/pkgs/build-support/rust/defaultCrateOverrides.nix
> @@ -0,0 +1,7 @@
> +{ pkgs, ... }:

For composability we avoid referencing `pkgs` in nixpkgs.

```diff
- { pkgs, ... }:
- with pkgs;
+ { pkgconfig, sqlite, ... }:
```
