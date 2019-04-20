From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python37Packages.cryptography: 2.5 -> 2.6.1
Date: Sat, 20 Apr 2019 21:43:09 +0000
Message-ID: <56690.rc277147262@nixpkgs.nixlore.dev>
In-Reply-To: <56690.patch.186fc20392a9@nixpkgs.nixlore.dev>
References: <56690@nixpkgs.nixlore.dev> <56690.patch.186fc20392a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56690#discussion_r277147262
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -20,18 +20,17 @@
> [...]
> -    sha256 = "00c4d7gvsymlaw0r13zrm32dcnarmpayjyrh65yymlmr6mrbcij9";
> +    sha256 = "19iwz5avym5zl6jrrrkym1rdaa9h61j20ph4cswsqgv8xg5j3j16";
>    };
>  
>    outputs = [ "out" "dev" ];
>  
> -  buildInputs = [ openssl cryptography_vectors ]
> +  buildInputs = [ openssl ]

Should `openssl` be pointed towards `openssl_1_1`? At least for `sourcehut` to work support for `ed25519` is needed which isn't provided by the default `openssl`.

```
    File "/nix/store/jszvzjmq5nx90dlw8d80hcyfwzzqzj7p-python3.7-cryptography-2.6.1/lib/python3.7/site-packages/cryptography/hazmat/primitives/asymmetric/ed25519.py", line 63, in from_private_bytes
      _Reasons.UNSUPPORTED_PUBLIC_KEY_ALGORITHM
  cryptography.exceptions.UnsupportedAlgorithm: ed25519 is not supported by this version of OpenSSL.
```
