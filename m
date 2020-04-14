From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.stgit: Fix broken package.
Date: Tue, 14 Apr 2020 12:40:14 +0000
Message-ID: <84198.rc408103199@nixpkgs.nixlore.dev>
In-Reply-To: <84198.patch.da26ed403adb@nixpkgs.nixlore.dev>
References: <84198@nixpkgs.nixlore.dev> <84198.patch.da26ed403adb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84198#discussion_r408103199
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/stgit/default.nix b/pkgs/applications/version-management/git-and-tools/stgit/default.nix
> @@ -14,7 +14,8 @@ stdenv.mkDerivation {
>      sha256 = "0xpvs5fa50rrvl2c8naha1nblk5ip2mgg63a9srqqxfx6z8qmrfz";
>    };
>  
> -  buildInputs = [ python2 git ];
> +  nativeBuildInputs = [ git ];
> +  buildInputs = [ python3 ];

```suggestion
```

the builder does this and will always implicate the proper python version
