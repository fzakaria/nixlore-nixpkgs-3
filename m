From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] run: init at 0.7.0
Date: Mon, 06 Jan 2020 14:32:49 +0000
Message-ID: <77081.rc363317138@nixpkgs.nixlore.dev>
In-Reply-To: <77081.patch.22622e99a369@nixpkgs.nixlore.dev>
References: <77081@nixpkgs.nixlore.dev> <77081.patch.22622e99a369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77081#discussion_r363317138
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/run/default.nix b/pkgs/development/tools/run/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  pname = "run";
> +  version = "0.7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "TekWizely";
> +    repo = "run";
> +    rev = "v${version}";
> +    sha256 = "04p112ciyn1zc86is49rjdvv0a0vbiyhqbhqr468f4iz3ifmfis5";

Having a hash mismatch (double-checked with `nix-prefetch-github --rev v0.7.0 TekWizely run`)

```
hash mismatch in fixed-output derivation '/nix/store/yxv3d0s2ckazjy21xh3m0xla3hi11ind-source':
  wanted: sha256:04p112ciyn1zc86is49rjdvv0a0vbiyhqbhqr468f4iz3ifmfis5
  got:    sha256:0365nvsqrlagrp08sifbdk3rgy7r4hmp3sx5zhizamadfcj2fsv6
```

```suggestion
    sha256 = "0365nvsqrlagrp08sifbdk3rgy7r4hmp3sx5zhizamadfcj2fsv6";
```
