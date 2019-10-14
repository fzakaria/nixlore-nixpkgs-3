From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: discover extension packs at runtime
Date: Mon, 14 Oct 2019 15:48:09 +0000
Message-ID: <71127.rc334547764@nixpkgs.nixlore.dev>
In-Reply-To: <71127.patch.4181d4d5f8ea@nixpkgs.nixlore.dev>
References: <71127@nixpkgs.nixlore.dev> <71127.patch.4181d4d5f8ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71127#discussion_r334547764
X-GitHub-Login: matthewbauer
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

Can’t we keep the fetchurl here?
