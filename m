From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc-arm-bin: init at 9.2-2019.12
Date: Fri, 17 Apr 2020 14:07:28 +0000
Message-ID: <78712.rc410246982@nixpkgs.nixlore.dev>
In-Reply-To: <78712.patch.91f19d3b97a2@nixpkgs.nixlore.dev>
References: <78712@nixpkgs.nixlore.dev> <78712.patch.91f19d3b97a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78712#discussion_r410246982
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8232,6 +8232,13 @@ in
>    gcc-arm-embedded-9 = callPackage ../development/compilers/gcc-arm-embedded/9 {};
>    gcc-arm-embedded = gcc-arm-embedded-9;
>  
> +  gcc-arm-bin-9 = { target } : callPackage ../development/compilers/gcc-arm-bin/9 { target = target; };

What is the difference between the precompiled ones and `pkgsCross.armv7l-hf-multiplatform.buildPackages.gcc`?
