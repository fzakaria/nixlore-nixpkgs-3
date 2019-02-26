From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs_1_8: Include support for Linux 4.20
Date: Tue, 26 Feb 2019 20:35:01 +0000
Message-ID: <56080.rc260475348@nixpkgs.nixlore.dev>
In-Reply-To: <56080.rc260446439@nixpkgs.nixlore.dev>
References: <56080@nixpkgs.nixlore.dev> <56080.rc260446439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56080#discussion_r260475348
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/1.8/module.nix b/pkgs/servers/openafs/1.8/module.nix
> @@ -11,6 +11,8 @@ in stdenv.mkDerivation rec {
>    name = "openafs-${version}-${kernel.modDirVersion}";
>    inherit version src;
>  
> +  patches = [ ./linux-4.20.patch ];

I did not realize that. I just tried it, but the line numbers have changed significantly between OpenAFS 1.8.2 and git versions, so the patches don't apply. My attempt is in the [openafs-broken](https://github.com/artemist/nixpkgs/tree/openafs-broken) branch of my fork
