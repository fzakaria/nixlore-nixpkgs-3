From: "kmcopper" <kmcopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improvements to the NixOS Hardened Profile
Date: Thu, 02 Apr 2020 08:32:49 +0000
Message-ID: <73763.rc402140980@nixpkgs.nixlore.dev>
In-Reply-To: <73763.rc401724273@nixpkgs.nixlore.dev>
References: <73763@nixpkgs.nixlore.dev> <73763.rc401724273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73763#discussion_r402140980
X-GitHub-Login: kmcopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
> @@ -14,12 +14,17 @@ with lib;
> [...]
> +
>    security.hideProcessInformation = mkDefault true;
>  
>    security.lockKernelModules = mkDefault true;
>  
>    security.allowUserNamespaces = mkDefault false;
>  
> +  nix.useSandbox = mkDefault false;

> Debian (used to?) carry a patch that allowed disabling unprivileged ns only. Vanilla kernel is all or nothing, iirc.

Here is the relevant debian [patch](https://salsa.debian.org/kernel-team/linux/-/blob/master/debian/patches/debian/add-sysctl-to-disallow-unprivileged-CLONE_NEWUSER-by-default.patch)

> Should security.allowUserNamespaces imply nix.useSandbox?

Yes probably.

 Ideally I would prefer to rewrite a more scoped patch for the kernel that was a restricted user namespace patch to only allow the build user group and maybe one additional group so namespaces could be used additionally by say a user wanting to benefit from giving chromium/other applications access to the user namespaces but not giving it system wide to every user. I'm more then willing to create an additional PR with the debian patch if it's desired and modify this accordingly if it helps this get merged quickly.
