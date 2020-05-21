From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs_1_8: include 5.6 fixes
Date: Thu, 21 May 2020 22:05:08 +0000
Message-ID: <88552.rc428941590@nixpkgs.nixlore.dev>
In-Reply-To: <88552.patch.027908357f35@nixpkgs.nixlore.dev>
References: <88552@nixpkgs.nixlore.dev> <88552.patch.027908357f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88552#discussion_r428941590
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/1.8/module.nix b/pkgs/servers/openafs/1.8/module.nix
> @@ -16,6 +18,22 @@ in stdenv.mkDerivation {
>  
>    buildInputs = [ kerberos ];
>  
> +  patches = [
> +    # openafs 5.6 patches, included in the next release
> +    (fetchpatch {
> +      url = "https://github.com/openafs/openafs/commit/77501b48485ed41013a065d05e9b7193884c2267.patch";

The commit in openafs-stable-1_8_x is https://github.com/openafs/openafs/commit/34f1689b7288688550119638ee9959e453fde414.patch.
