From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: support i386-pc-elf target, make errors prettier
Date: Wed, 21 Nov 2018 04:11:15 +0000
Message-ID: <50562.rc235248652@nixpkgs.nixlore.dev>
In-Reply-To: <50562.rc235247849@nixpkgs.nixlore.dev>
References: <50562@nixpkgs.nixlore.dev> <50562.rc235247849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50562#discussion_r235248652
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -174,14 +176,17 @@ rec {
>    types.kernel = enum (attrValues kernels);
>  
>    kernels = with execFormats; with kernelFamilies; setTypes types.openKernel {
> +    # kernel-less targets
> +    elf     = { execFormat = elf;     families = { inherit none; }; };

And barely an ABI, since that normally refers to the machine code itself not the container.
