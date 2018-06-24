From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 17.11.5 -> 17.11.7, pyslurm: 20180427 -> 20180604
Date: Sun, 24 Jun 2018 20:57:16 +0000
Message-ID: <42536.rc197652689@nixpkgs.nixlore.dev>
In-Reply-To: <42536.patch.e3b00d14a069@nixpkgs.nixlore.dev>
References: <42536@nixpkgs.nixlore.dev> <42536.patch.e3b00d14a069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42536#discussion_r197652689
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/computing/slurm/default.nix b/pkgs/servers/computing/slurm/default.nix
> @@ -8,11 +8,16 @@
>  
>  stdenv.mkDerivation rec {
>    name = "slurm-${version}";
> -  version = "17.11.5";
> +  version = "17.11.7";

The current `slurm` build doesn't work if you try to rebuild from source, since the upstream tarball has disappeared after schedmd swapped it to the latest release.
