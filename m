From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Feature/mingw coreutils
Date: Wed, 18 Jul 2018 20:32:34 +0000
Message-ID: <43710.rc203519541@nixpkgs.nixlore.dev>
In-Reply-To: <43710.patch.38157e88d8d2@nixpkgs.nixlore.dev>
References: <43710@nixpkgs.nixlore.dev> <43710.patch.38157e88d8d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43710#discussion_r203519541
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -40,7 +40,7 @@ let
>    libc_lib = if libc == null then null else getLib libc;
>    cc_solib = getLib cc;
>    # The wrapper scripts use 'cat' and 'grep', so we may need coreutils.
> -  coreutils_bin = if nativeTools then "" else getBin coreutils;
> +  coreutils_bin = if (nativeTools || targetPlatform.isWindows) then "" else getBin coreutils;

I still think this one is in error? It means cc-wrapper *won't* use coreutils, which seems wrong.
