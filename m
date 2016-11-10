From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] subsurface init at 4.5.6 and dependencies (libdivecomputer, libmarble-ssrf, libgit2 @ 0.23.2)
Date: Thu, 10 Nov 2016 21:22:22 +0000
Message-ID: <20311.rc87488134@nixpkgs.nixlore.dev>
In-Reply-To: <20311.patch.90377526eba1@nixpkgs.nixlore.dev>
References: <20311@nixpkgs.nixlore.dev> <20311.patch.90377526eba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20311#discussion_r87488134
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3716,6 +3720,12 @@ in
>  
>    sstp = callPackage ../tools/networking/sstp {};
>  
> +  subsurface =
> +    let callpkg = qt55.callPackage;

This let seems fairly unnecessary to me.
