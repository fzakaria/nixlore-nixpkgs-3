From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: switch to 12
Date: Thu, 14 May 2020 17:53:38 +0000
Message-ID: <85764.rc425326349@nixpkgs.nixlore.dev>
In-Reply-To: <85764.patch.dff6cc0e51f8@nixpkgs.nixlore.dev>
References: <85764@nixpkgs.nixlore.dev> <85764.patch.dff6cc0e51f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85764#discussion_r425326349
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/generate.sh b/pkgs/development/node-packages/generate.sh
> @@ -6,6 +6,6 @@ node2nix=$(nix-build ../../.. --no-out-link -A nodePackages.node2nix)
>  
>  cd ${DIR}
>  rm -f ./node-env.nix
> -for version in 10 12 13; do
> +for version in 12 13; do

Hm, maybe we could drop nodejs-13 and use nodejs-14 instead? (That is: we're keeping LTS and latest stable).

```suggestion
for version in 12 14; do
```

Or even better have just one set of node_packages as suggest by @marsam above
