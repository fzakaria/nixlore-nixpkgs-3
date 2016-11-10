From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 05:06:31 +0000
Message-ID: <16540.rc87329293@nixpkgs.nixlore.dev>
In-Reply-To: <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87329293
X-GitHub-Login: matthewbauer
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

pkill may actually be buildable with the extra header files we've found. These are needed:
- xpc/xpc.h
- os/base_private.h
- _simple.h
