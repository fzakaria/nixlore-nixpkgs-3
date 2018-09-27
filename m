From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.generic-lens: dontCheck
Date: Thu, 27 Sep 2018 19:38:04 +0000
Message-ID: <47424.rc221051498@nixpkgs.nixlore.dev>
In-Reply-To: <47424.patch.550fe159f0c1@nixpkgs.nixlore.dev>
References: <47424@nixpkgs.nixlore.dev> <47424.patch.550fe159f0c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47424#discussion_r221051498
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1150,4 +1150,7 @@ self: super: {
>      };
>    };
>  
> +  # https://github.com/kcsongor/generic-lens/pull/60
> +  generic-lens = dontCheck super.generic-lens;
> +

Why not fix the test-suite using the patch in the PR, as in:

```nix
{
  # https://github.com/kcsongor/generic-lens/pull/60
  generic-lens = appendPatch super.generic-lens (pkgs.fetchpatch {
    url = https://github.com/kcsongor/generic-lens/commit/d9af1ec22785d6c21e928beb88fc3885c6f05bed.patch;
    sha256 = "0ljwcha9l52gs5bghxq3gbzxfqmfz3hxxcg9arjsjw8f7kw946xq";
  });
}
```
