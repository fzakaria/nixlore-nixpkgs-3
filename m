From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] FreeBSD packages: Init at 13.1
Date: Tue, 20 Apr 2021 10:26:21 +0000
Message-ID: <82131.rc616554290@nixpkgs.nixlore.dev>
In-Reply-To: <82131@nixpkgs.nixlore.dev>
References: <82131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82131#discussion_r616554290
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -38,12 +29,12 @@ let
> [...]
>      extraPaths = [ ];
>  
> -    nativeBuildInputs = [
> +    nativeBuildInputs = with buildPackages.netbsd; [
>        bsdSetupHook netbsdSetupHook
> -      makeMinimal install tsort lorder mandoc groff statHook
> +      makeMinimal
> +      install tsort lorder mandoc groff statHook

A bit of a nitpick, but this is a bit of a scoping mess with thing explicitly coming from `buildPackages.netbsd` and stuff like `mandoc` coming from the expressions inputs (and thus implicitly from `buildPackages`).

 This is mostly about readabilty, I was a bit confused about this for half a minute.

Also applies to FreeBSD's `mkDerivation`.
