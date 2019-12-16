From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: init at 1.2.1
Date: Mon, 16 Dec 2019 00:03:03 +0000
Message-ID: <75527.rc358017224@nixpkgs.nixlore.dev>
In-Reply-To: <75527.patch.9a8454a7a9e1@nixpkgs.nixlore.dev>
References: <75527@nixpkgs.nixlore.dev> <75527.patch.9a8454a7a9e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75527#discussion_r358017224
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15091,6 +15091,10 @@ in
>  
>    haka = callPackage ../tools/security/haka { };
>  
> +  hasura-graphql-engine = (callPackage ../servers/hasura { }).graphql-engine;
> +
> +  hasura-cli = (callPackage ../servers/hasura { }).cli;

I'd suggest
```
inherit (callPackage ../servers/hasura { })
  hasura-cli
  hasura-graphql-engine
;
```
We already have precendents of this style in `all-packages.nix`. But sure, this is optional.
