From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 13:52:57 +0000
Message-ID: <16540.rc87396908@nixpkgs.nixlore.dev>
In-Reply-To: <16540.rc87329293@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.rc87329293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87396908
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/xcode.nix b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/xcode.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, appleDerivation, fetchurl, xcbuild, libcxx }:
> +
> +appleDerivation {
> +  # disable pkill from build
> +  patchPhase = ''
> +    substituteInPlace adv_cmds.xcodeproj/project.pbxproj \
> +      --replace "FD201DC214369B4200906237 /* pkill.c in Sources */," ""

I'm not too concerned about `pkill`, honestly. For now I'd just leave it the way you have it, possibly with some breadcrumbs in a comment telling people where to find the missing headers. But tbh, since `pkill` isn't needed for bootstrap I probably wouldn't pull in the osx private SDK to the bootstrap just to support `pkill`. Perhaps eventually we can put a conditional dependency on the developer SDK (which I still need to update) and do this more cleanly with official Apple headers, and then only enable `pkill` if the condition is true.
