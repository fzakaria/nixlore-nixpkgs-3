From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] FOSS FPGA toolchain: bump versions and enable tests
Date: Thu, 05 Sep 2019 03:22:59 +0000
Message-ID: <68107.rc321060057@nixpkgs.nixlore.dev>
In-Reply-To: <68107.patch.1fbbda59708e@nixpkgs.nixlore.dev>
References: <68107@nixpkgs.nixlore.dev> <68107.patch.1fbbda59708e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68107#discussion_r321060057
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nextpnr/default.nix b/pkgs/development/compilers/nextpnr/default.nix
> @@ -54,6 +56,8 @@ with stdenv; mkDerivation rec {
>        --replace 'git log -1 --format=%h' 'echo ${substring 0 11 src.rev}'
>    '';
>  
> +  doCheck = true;
> +  checkTarget = "test";

this is the default, shouldn't be needed
```suggestion
```
