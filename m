From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: discover extension packs at runtime
Date: Wed, 16 Oct 2019 12:36:59 +0000
Message-ID: <71127.rc335447388@nixpkgs.nixlore.dev>
In-Reply-To: <71127.rc334547764@nixpkgs.nixlore.dev>
References: <71127@nixpkgs.nixlore.dev> <71127.rc334547764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71127#discussion_r335447388
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/extpack.nix b/pkgs/applications/virtualization/virtualbox/extpack.nix
> @@ -1,20 +1,28 @@
> [...]
> -  url = "https://download.virtualbox.org/virtualbox/${version}/${name}";
> -  sha256 =
> -    # Manually sha256sum the extensionPack file, must be hex!
> -    # Thus do not use `nix-prefetch-url` but instead plain old `sha256sum`.
> -    # Checksums can also be found at https://www.virtualbox.org/download/hashes/${version}/SHA256SUMS
> -    let value = "27a0956940654b0accf4d79692078bd496d9f062e4ed3da69e5421cba8d1e444";
> -    in assert (builtins.stringLength value) == 64; value;
> +stdenv.mkDerivation rec {

IIRC, Virtualbox wants to have that `$pname` in `VBOX_EXTPACK_DIR`. We could do all the extracting and moving around in the wrapper, but…

I also like it being a proper derivation, with all the ways to modify, fixup and patch(elf) it.

On top of that, we could start supporting multiple virtualbox extension packs.
The `virtualbox` derivation currently also produces a `$out/libexec/virtualbox/ExtensionPacks/Oracle_VBoxDTrace_Extension_Pack` - I'm not sure if anybody is using that, but moving it to a separate output and adding it to the list of exposed extpacks sounds useful.
