From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Thu, 03 Jan 2019 19:03:02 +0000
Message-ID: <53261.rc245099920@nixpkgs.nixlore.dev>
In-Reply-To: <53261.rc244907294@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev> <53261.rc244907294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#discussion_r245099920
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger-autosync/default.nix b/pkgs/applications/office/ledger-autosync/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, lib, python3Packages, fetchurl }:
> +
> +python3Packages.buildPythonApplication rec {
> +  version = "1.0.0";
> +  src = fetchurl {
> +    url = "https://github.com/egh/ledger-autosync/archive/v${version}.tar.gz";

> Can you pass a whole file tree to sha256sum? I'm a bit confused still.

The actual tooling you can you to get this hash would be
```
nix-prefetch-url --unpack https://github.com/egh/ledger-autosync/archive/v1.0.0.tar.gz
```

We do `--unpack` because it's hashed after the content is unpacked.

Though I tend to do the `trust on first use model` thingy, where you make `sha256` a probably wrong value
```
0000000000000000000000000000000000000000000000000000
```
then we replace it with the hash nix expected after calculating it. 
(that's in the output when you try to build it btw)
