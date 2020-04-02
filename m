From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support removing python from zfs/grub closure
Date: Thu, 02 Apr 2020 21:04:13 +0000
Message-ID: <84129.rc402595827@nixpkgs.nixlore.dev>
In-Reply-To: <84129.patch.12c1fdda091a@nixpkgs.nixlore.dev>
References: <84129@nixpkgs.nixlore.dev> <84129.patch.12c1fdda091a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84129#discussion_r402595827
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16918,7 +16918,7 @@ in
>  
>      zenpower = callPackage ../os-specific/linux/zenpower { };
>  
> -    inherit (callPackage ../os-specific/linux/zfs {
> +    inherit (callPackages ../os-specific/linux/zfs {

unrelated to PR, but what's the difference between callPackage and callPackages

I could only find https://github.com/NixOS/nixpkgs/issues/36354 and what's in the source:
```
callPackages = lib.callPackagesWith splicedPackagesWithXorg;
```
but that still doesn't explain what's going on.
