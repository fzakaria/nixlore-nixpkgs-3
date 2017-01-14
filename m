From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 01:42:22 +0000
Message-ID: <21268.rc96104403@nixpkgs.nixlore.dev>
In-Reply-To: <21268.rc96099943@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.rc96099943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96104403
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/gnu/default.nix b/pkgs/os-specific/gnu/default.nix
> @@ -12,7 +12,7 @@ let
>    callPackage = newScope gnu;
>  
>    gnu = {
> -    hurdCross = forceNativeDrv (callPackage ./hurd {
> +    hurdCross = forcedNativePackages.callPackage ./hurd {

:+1:
