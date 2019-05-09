From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spl: fix build with linux 5.1
Date: Thu, 09 May 2019 17:33:43 +0000
Message-ID: <61181.rc282589025@nixpkgs.nixlore.dev>
In-Reply-To: <61181.rc282577190@nixpkgs.nixlore.dev>
References: <61181@nixpkgs.nixlore.dev> <61181.rc282577190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61181#discussion_r282589025
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/spl/default.nix b/pkgs/os-specific/linux/spl/default.nix
> @@ -21,6 +21,11 @@ stdenv.mkDerivation rec {
>  
>    patches = [ ./install_prefix.patch ];
>  
> +  # Backported fix for 0.7.13 to build with 5.1, please remove when updating to 0.7.14
> +  postPatch = optionalString (versionAtLeast kernel.version "5.1") ''

As mentioned in the commit message:

>This can't be applied cleanly as a patch, since spl has been moved
>into the zfs repo since 0.7.13.
