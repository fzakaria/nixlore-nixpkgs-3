From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] opencascade-occt: init at 7.3.0p2
Date: Sun, 17 Feb 2019 18:49:32 +0000
Message-ID: <55561.rc257517698@nixpkgs.nixlore.dev>
In-Reply-To: <55561.patch.ba32006921ef@nixpkgs.nixlore.dev>
References: <55561@nixpkgs.nixlore.dev> <55561.patch.ba32006921ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55561#discussion_r257517698
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11853,6 +11853,7 @@ in
>    openbabel = callPackage ../development/libraries/openbabel { };
>  
>    opencascade = callPackage ../development/libraries/opencascade { };
> +  opencascade_7_3_0 = callPackage ../development/libraries/opencascade-occt { };

If occt is different from oce, then it shouldn't have the same attr prefix.
```suggestion
  opencascade-occt_7_3_0 = callPackage ../development/libraries/opencascade-occt { };
```
