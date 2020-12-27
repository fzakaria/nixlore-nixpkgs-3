From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vvvvvv: init at 2.3-git-2020-11-22
Date: Sun, 27 Dec 2020 23:01:47 +0000
Message-ID: <79068.rc549174124@nixpkgs.nixlore.dev>
In-Reply-To: <79068.patch.4dbd8c51ba28@nixpkgs.nixlore.dev>
References: <79068@nixpkgs.nixlore.dev> <79068.patch.4dbd8c51ba28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79068#discussion_r549174124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24712,6 +24712,8 @@ in
>      libpng = libpng12;
>    };
>  
> +  vvvvvv = callPackage ../games/vvvvvv { };

```suggestion
  vvvvvv = callPackage ../games/vvvvvv {
    inherit (darwin.apple_sdk.frameworks) Foundation;
  };
```
