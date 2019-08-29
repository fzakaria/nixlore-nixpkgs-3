From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtpass: 1.2.3 -> 1.3.0
Date: Thu, 29 Aug 2019 02:15:49 +0000
Message-ID: <67660.rc318861648@nixpkgs.nixlore.dev>
In-Reply-To: <67660.patch.8de860b60d0d@nixpkgs.nixlore.dev>
References: <67660@nixpkgs.nixlore.dev> <67660.patch.8de860b60d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67660#discussion_r318861648
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qtpass/default.nix b/pkgs/applications/misc/qtpass/default.nix
> @@ -1,20 +1,29 @@
> [...]
> +      url = "https://github.com/IJHack/QtPass/commit/aba8c4180f0ab3d66c44f88b21f137b19d17bde8.patch";
> +      sha256 = "009bcq0d75khmaligzd7736xdzy6a8s1m9dgqybn70h801h92fcr";
> +    })
> +  ];
> +
>    enableParallelBuilding = true;
>  
>    qtWrapperArgs = [

You can shorten this to:
```nix
qtWrapperArgs = [
    "--suffix PATH : ${lib.makeBinPath [ git gnupg pass ]}"
];
```
