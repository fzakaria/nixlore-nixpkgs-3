From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update cargo builder to fetch registry dynamically.
Date: Tue, 03 Oct 2017 12:11:06 +0000
Message-ID: <27964.rc142382778@nixpkgs.nixlore.dev>
In-Reply-To: <27964.rc131548016@nixpkgs.nixlore.dev>
References: <27964@nixpkgs.nixlore.dev> <27964.rc131548016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27964#discussion_r142382778
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/cargo-local-registry.nix b/pkgs/build-support/rust/cargo-local-registry.nix
> @@ -0,0 +1,33 @@
> +{ fetchurl, stdenv }:
> +
> +let
> +  version = "0.1.4";
> +  platform =
> +    if stdenv.system == "x86_64-linux"

So I'm not an expert on the differences but it seems like cargo-local-registry is designed to "mirror" the required dependencies whereas cargo-vendor is supposed to the upstream project to vendor dependencies themselves. Either will probably work in practice but cargo-local-registry looks like a better fit for our use case.

And it seems like the bootstrapping issue shouldn't be a major concern as cargo can cross-compile easily. Someone just needs to but in some effort to bootstrap the first version.

That being said I'm happy for whatever solution works.
