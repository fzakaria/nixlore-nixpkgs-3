From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lab: generate and install zsh completion
Date: Wed, 20 Mar 2019 05:36:54 +0000
Message-ID: <57842.rc267190916@nixpkgs.nixlore.dev>
In-Reply-To: <57842.patch.68ded8b4ec84@nixpkgs.nixlore.dev>
References: <57842@nixpkgs.nixlore.dev> <57842.patch.68ded8b4ec84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57842#discussion_r267190916
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/lab/default.nix b/pkgs/applications/version-management/git-and-tools/lab/default.nix
> @@ -1,27 +1,31 @@
> [...]
>      rev = "v${version}";
>      sha256 = "1210cf6ss4ivm2jxq3k3c34vpra02pl91fpmvqbvw5sm53j7xfaf";
>    };
>  
> -  goDeps = ./deps.nix;
> +  subPackages = [ "." ];
> +
> +  modSha256 = "0bw47dd1b46ywsian2b957a4ipm77ncidipzri9ra39paqlv7abb";

```suggestion
  modSha256 = "1g72fnkibmdd9i20wgp5fjf556xp2xwan06dmn3f5rkmnicy3ccl";
```

as reported by ofborg.
