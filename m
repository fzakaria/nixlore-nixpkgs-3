From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc-arm-bin: init at 9.2-2019.12
Date: Fri, 17 Apr 2020 14:33:48 +0000
Message-ID: <78712.rc410264074@nixpkgs.nixlore.dev>
In-Reply-To: <78712.rc410246982@nixpkgs.nixlore.dev>
References: <78712@nixpkgs.nixlore.dev> <78712.rc410246982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78712#discussion_r410264074
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8232,6 +8232,13 @@ in
>    gcc-arm-embedded-9 = callPackage ../development/compilers/gcc-arm-embedded/9 {};
>    gcc-arm-embedded = gcc-arm-embedded-9;
>  
> +  gcc-arm-bin-9 = { target } : callPackage ../development/compilers/gcc-arm-bin/9 { target = target; };

The precompiled ones are sort of "golden reference" versions provided by Arm (regarding exact compiler version, flags etc.). Some projects (e.g. OP-TEE) would download them, but I'm more comfortable with keeping such stuff in the nix store instead of copies cluttering my home.
