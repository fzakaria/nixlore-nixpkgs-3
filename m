From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: add uefi support
Date: Fri, 01 May 2020 05:18:06 +0000
Message-ID: <85094.rc418420809@nixpkgs.nixlore.dev>
In-Reply-To: <85094.patch.a09878c20568@nixpkgs.nixlore.dev>
References: <85094@nixpkgs.nixlore.dev> <85094.patch.a09878c20568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85094#discussion_r418420809
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
> @@ -1,14 +1,15 @@
> [...]
> -  src = fetchFromRepoOrCz {
> -    repo = "syslinux";
> +  src = fetchgit {
> +    url = "https://repo.or.cz/syslinux";
>      rev = "b40487005223a78c3bb4c300ef6c436b3f6ec1f7";
> -    sha256 = "1qrxl1114sr2i2791z9rf8v53g200aq30f08808d7i8qnmgvxl2w";
> +    sha256 = "1acf6byx7i6vz8hq6mra526g8mf7fmfhid211y8nq0v6px7d3aqs";
> +    fetchSubmodules = true;

You're dropping `fetchFromRepoOrCz` because of a lack of submodule support?
