From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multilib-capable clang, multilib tests
Date: Tue, 05 Dec 2017 10:33:25 +0000
Message-ID: <32215.rc154904671@nixpkgs.nixlore.dev>
In-Reply-To: <32215.patch.9d8f9b2e531b@nixpkgs.nixlore.dev>
References: <32215@nixpkgs.nixlore.dev> <32215.patch.9d8f9b2e531b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32215#discussion_r154904671
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5581,6 +5581,21 @@ with pkgs;
>  
>    gcc_multi = wrapCCMulti gcc;
>  
> +  llvm-multi = llvmPkgs:

This does not look like a good name, since it seems to be about clang, not llvm in general. Maybe `wrapClangMulti`?
