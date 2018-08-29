From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Wed, 29 Aug 2018 19:11:20 +0000
Message-ID: <45727.rc213800562@nixpkgs.nixlore.dev>
In-Reply-To: <45727.patch.c4c6df7f58e3@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev> <45727.patch.c4c6df7f58e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#discussion_r213800562
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -11,8 +11,8 @@
>  , hostPlatform
>  , buildPackages
>  , withSelinux ? false, libselinux
> -, withLibseccomp ? libseccomp.meta.available, libseccomp
> -, withKexectools ? kexectools.meta.available, kexectools
> +, withLibseccomp ? !stdenv.hostPlatform.isRiscV, libseccomp

As mentioned in my comment, I think this can be replaced with ```any (x: x == stdenv.system) libseccomp.meta.platforms```. This avoids the ```allowBroken``` issue while also making it more reusable for other platforms.
