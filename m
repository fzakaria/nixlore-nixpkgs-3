From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Feature/mingw fixes
Date: Mon, 16 Jul 2018 22:17:16 +0000
Message-ID: <43559.rc202842243@nixpkgs.nixlore.dev>
In-Reply-To: <43559.patch.092369cd6672@nixpkgs.nixlore.dev>
References: <43559@nixpkgs.nixlore.dev> <43559.patch.092369cd6672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43559#discussion_r202842243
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

This `coreutils` for the build platform, not host platform, so why disable it?
