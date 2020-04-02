From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support removing python from zfs/grub closure
Date: Thu, 02 Apr 2020 22:37:54 +0000
Message-ID: <84129.rc402636115@nixpkgs.nixlore.dev>
In-Reply-To: <84129.rc402595827@nixpkgs.nixlore.dev>
References: <84129@nixpkgs.nixlore.dev> <84129.rc402595827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84129#discussion_r402636115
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

ah, that makes sense. I feel like this should be documented somewhere more formally.

Thank you for the explanation.
