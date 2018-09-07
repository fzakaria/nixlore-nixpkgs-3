From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptsetup: revert last update
Date: Fri, 07 Sep 2018 22:06:44 +0000
Message-ID: <46151.rc216098655@nixpkgs.nixlore.dev>
In-Reply-To: <46151.rc215642536@nixpkgs.nixlore.dev>
References: <46151@nixpkgs.nixlore.dev> <46151.rc215642536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46151#discussion_r216098655
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cryptsetup/default.nix b/pkgs/os-specific/linux/cryptsetup/default.nix
> @@ -38,6 +38,8 @@ stdenv.mkDerivation rec {
>    buildInputs = [ lvm2 json_c openssl libuuid popt ]
>      ++ stdenv.lib.optional enablePython python2;
>  
> +  doCheck = true;

Either 

- disable this filesystem-dependent test
- create a nixos test to run complete the tests in a VM where we can control the file system type.

O_DIRECT is not implemented on zfs. It is a braindead interface anyway.
Reverting just because a test does not work in our build environment is pointless as the test works perfectly fine without it.
Actually we already have integration tests for cryptsetup. And don't think we need to duplicate upstream testing beyond a certain level in our own systems. Most of the critical stuff in cryptsetup is implemented in the kernel anyway.
