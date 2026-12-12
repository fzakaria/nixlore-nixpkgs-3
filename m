From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrefly: 1.4.1 -> 1.5.2
Date: Sat, 12 Dec 2026 17:58:15 +0000
Message-ID: <595980.rc4899808874@nixpkgs.nixlore.dev>
In-Reply-To: <595980.patch.71b1dc692c23@nixpkgs.nixlore.dev>
References: <595980@nixpkgs.nixlore.dev> <595980.patch.71b1dc692c23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595980#discussion_r4899808874
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212175815.lfDvzr6vAX2s_s8MVXWb7huWMMdY_PBIIEsO8ZhHS7I@z>

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
> @@ -14,18 +14,18 @@
> [...]
> -    hash = "sha256-hzHMT9xZnBT8tYt7JeJd4dglCKmOc/2sfJmPHI2o4uU=";
> +    hash = "sha256-JcA/UGve8s0BjRj88NfE71ePvGTBNXtgqXkS66mfFkA=";
>    };
>  
>    buildAndTestSubdir = "pyrefly";
>  
> -  cargoHash = "sha256-PQ4O4gBDXouiKaBgH7RFrWSdM9gcBFBGJxcSA+n/BwI=";
> +  cargoHash = "sha256-cA/eaPjPaifQ8/Di7d949nKHJieuqVbytDeGYfgP/Uk=";

i tried this and it built separately outside nixpkgs, so hoping it'll work here too:
```diff
- sha256-cA/eaPjPaifQ8/Di7d949nKHJieuqVbytDeGYfgP/Uk=
+ sha256-Os55Le0/1SMholggBpzgf2P+BQHW4Br5+l19gInK9+4=
```
got it from `nixpkgs-review pr 595980`:
```
error: hash mismatch in fixed-output derivation '/nix/store/ynwiqncca2fqzf5fv94iz0n0icmq1sbp-pyrefly-1.5.2-vendor-staging.drv':
         specified: sha256-cA/eaPjPaifQ8/Di7d949nKHJieuqVbytDeGYfgP/Uk=
            got:    sha256-Os55Le0/1SMholggBpzgf2P+BQHW4Br5+l19gInK9+4=
```
