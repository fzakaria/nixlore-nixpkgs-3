From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: disable gold when building on darwin
Date: Wed, 07 Aug 2019 20:19:34 +0000
Message-ID: <61301.rc311745215@nixpkgs.nixlore.dev>
In-Reply-To: <61301.rc310908258@nixpkgs.nixlore.dev>
References: <61301@nixpkgs.nixlore.dev> <61301.rc310908258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61301#discussion_r311745215
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -61,14 +63,7 @@ stdenv.mkDerivation rec {
>      ./0001-x86-Add-a-GNU_PROPERTY_X86_ISA_1_USED-note-if-needed.patch
>      ./0001-x86-Properly-merge-GNU_PROPERTY_X86_ISA_1_USED.patch
>      ./0001-x86-Properly-add-X86_ISA_1_NEEDED-property.patch
> -  ] ++ lib.optional stdenv.targetPlatform.isiOS ./support-ios.patch
> -    ++ lib.optional (stdenv.hostPlatform.isDarwin && stdenv.targetPlatform != stdenv.hostPlatform) [

I don't think it still applied cleanly, but it should be safe to readd if needed.
