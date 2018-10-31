From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/networking: do not copy /etc/rpc on non-glibc systems
Date: Wed, 31 Oct 2018 00:37:44 +0000
Message-ID: <49311.rc229533329@nixpkgs.nixlore.dev>
In-Reply-To: <49311.rc229105362@nixpkgs.nixlore.dev>
References: <49311@nixpkgs.nixlore.dev> <49311.rc229105362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49311#discussion_r229533329
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9739,6 +9739,12 @@ with pkgs;
>  
>    libcCross = assert stdenv.targetPlatform != stdenv.buildPlatform; libcCrossChooser stdenv.targetPlatform.libc;
>  
> +  ldd = {

Yeah that sounds like a good idea.
