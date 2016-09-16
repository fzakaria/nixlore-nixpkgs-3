From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemtap: init at 51b7ca
Date: Fri, 16 Sep 2016 14:33:06 +0000
Message-ID: <18658.rc79181528@nixpkgs.nixlore.dev>
In-Reply-To: <18658.patch.59ccacbcd3ad@nixpkgs.nixlore.dev>
References: <18658@nixpkgs.nixlore.dev> <18658.patch.59ccacbcd3ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18658#discussion_r79181528
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14963,6 +14963,8 @@ in
>    # linux only by now
>    synergy = callPackage ../applications/misc/synergy { };
>  
> +  systemtap = callPackage ../development/tools/profiling/systemtap { };
> +

You need to place this inside the `linuxPackagesFor` function so it can be built on other kernels than the default `linuxPackages`.
