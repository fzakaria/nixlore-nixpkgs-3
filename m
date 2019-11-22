From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for tuxedo-keyboard LED backlighting.
Date: Fri, 22 Nov 2019 09:52:35 +0000
Message-ID: <73885.rc349513017@nixpkgs.nixlore.dev>
In-Reply-To: <73885.patch.b9dd30d02678@nixpkgs.nixlore.dev>
References: <73885@nixpkgs.nixlore.dev> <73885.patch.b9dd30d02678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73885#discussion_r349513017
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16341,6 +16341,8 @@ in
>  
>      facetimehd = callPackage ../os-specific/linux/facetimehd { };
>  
> +    tuxedo-keyboard = callPackage ../os-specific/linux/firmware/tuxedo-keyboard { };

```suggestion
    tuxedo-keyboard = callPackage ../os-specific/linux/tuxedo-keyboard { };
```
I was mistaken during our call, the other drivers are one level up. The firmware folder is for binary blobs. Don't forget to also move the file.
