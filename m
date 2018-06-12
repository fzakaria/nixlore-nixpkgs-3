From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-hardkernel: Init at 4.14.47-139
Date: Tue, 12 Jun 2018 07:56:22 +0000
Message-ID: <41782.rc194644907@nixpkgs.nixlore.dev>
In-Reply-To: <41782.patch.2af60e20236e@nixpkgs.nixlore.dev>
References: <41782@nixpkgs.nixlore.dev> <41782.patch.2af60e20236e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41782#discussion_r194644907
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13603,6 +13603,13 @@ with pkgs;
>        ];
>    };
>  
> +  linux_hardkernel_4_14 = callPackages ../os-specific/linux/kernel/linux-hardkernel-4.14.nix {

Another thing I just noticed; do you want callPackage**s** here, or `callPackage` (no `s`) like the other kernels?
