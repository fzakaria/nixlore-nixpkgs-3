From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytop: init at 0.4.0
Date: Sun, 02 Feb 2020 02:47:27 +0000
Message-ID: <79021.rc373815048@nixpkgs.nixlore.dev>
In-Reply-To: <79021.patch.43686160bc49@nixpkgs.nixlore.dev>
References: <79021@nixpkgs.nixlore.dev> <79021.patch.43686160bc49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79021#discussion_r373815048
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7551,6 +7551,10 @@ in
>  
>    yeshup = callPackage ../tools/system/yeshup { };
>  
> +  ytop = callPackage ../tools/system/ytop {
> +    inherit (darwin) IOKit;

nitpick
```suggestion
    inherit (darwin.apple_sdk.frameworks) IOKit;
```
besides that, LGTM
