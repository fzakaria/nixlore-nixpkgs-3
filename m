From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel: fix cross compilation
Date: Mon, 15 Jan 2018 18:38:35 +0000
Message-ID: <33813.rc161591498@nixpkgs.nixlore.dev>
In-Reply-To: <33813.patch.7bb3a044be38@nixpkgs.nixlore.dev>
References: <33813@nixpkgs.nixlore.dev> <33813.patch.7bb3a044be38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33813#discussion_r161591498
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -65,31 +64,14 @@ let
> [...]
> -        cp = hostPlatform.platform;
> -      in {
> -        arch = cp.kernelArch;
> -        platformName = cp.name;
> -        kernelBaseConfig = cp.kernelBaseConfig;
> -        kernelTarget = cp.kernelTarget;
> -        autoModules = cp.kernelAutoModules;
> +    nativeBuildInputs = [ buildPackages.stdenv.cc perl ];

Should be a depsBuildBuild
