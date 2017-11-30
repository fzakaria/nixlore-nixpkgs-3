From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Thu, 30 Nov 2017 17:34:39 +0000
Message-ID: <31150.rc154147526@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc154072436@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc154072436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r154147526
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/defaultCrateOverrides.nix b/pkgs/build-support/rust/defaultCrateOverrides.nix
> @@ -0,0 +1,6 @@
> +{ pkgconfig, sqlite, openssl, ... }:
> +
> +{
> +  libsqlite3-sys = attrs: { buildInputs = [ pkgconfig sqlite ] ++ (attrs.buildInputs or []); };
> +  openssl-sys = attrs: { buildInputs = [ pkgconfig openssl ] ++ (attrs.buildInputs or []); };

I will not become this big. Most package won't need overriding. 
Our `defaultGemConfig` file is  only 342 lines long. Haskell overrides are in the same size magnitude. Having a long single line makes diffs hard to read.
