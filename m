From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Another batch of Python 2 removals
Date: Sun, 15 Dec 2019 00:45:05 +0000
Message-ID: <75668.rc357946344@nixpkgs.nixlore.dev>
In-Reply-To: <75668.rc357945222@nixpkgs.nixlore.dev>
References: <75668@nixpkgs.nixlore.dev> <75668.rc357945222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75668#discussion_r357946344
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16541,7 +16541,9 @@ in
>  
>    keyutils = callPackage ../os-specific/linux/keyutils { };
>  
> -  libselinux = callPackage ../os-specific/linux/libselinux { };
> +  libselinux = callPackage ../os-specific/linux/libselinux {
> +    python = python3;
> +  };

The reason I did not do that is because it is overridden in `python-packages.nix` and it felt weird having `python3 = python` there.
