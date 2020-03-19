From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] page: init at 2.3.4
Date: Thu, 19 Mar 2020 18:56:34 +0000
Message-ID: <82949.rc395251243@nixpkgs.nixlore.dev>
In-Reply-To: <82949.patch.f9b239e25acd@nixpkgs.nixlore.dev>
References: <82949@nixpkgs.nixlore.dev> <82949.patch.f9b239e25acd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82949#discussion_r395251243
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/page/default.nix b/pkgs/tools/misc/page/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "I60R";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1plnli0h9zcmncjn8xv1114lp4pw18hajcpmb1cbmhn43isqn3v5";
> +  };
> +
> +  cargoSha256 = "0z1qlz0kpj2vpg3snl51qhmdgs71d2g6bs9mjkb11j545z9b0rrf";

```suggestion
  cargoSha256 = "0kjfyyzz29fibazvfgvgh9ds3nnf8cpsm6d91d5jy47nbn060i75";
```

```
hash mismatch in fixed-output derivation '/nix/store/vs3i7lifk5gvjjvqs3pwjl7ds5hf1kcp-page-2.3.2-vendor.tar.gz':
  wanted: sha256:0z1qlz0kpj2vpg3snl51qhmdgs71d2g6bs9mjkb11j545z9b0rrf
  got:    sha256:0kjfyyzz29fibazvfgvgh9ds3nnf8cpsm6d91d5jy47nbn060i75
```
