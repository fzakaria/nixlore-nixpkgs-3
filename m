From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: fix rpath for native modules
Date: Sat, 22 Dec 2018 05:55:31 +0000
Message-ID: <52419.rc243727168@nixpkgs.nixlore.dev>
In-Reply-To: <52419.patch.351306304935@nixpkgs.nixlore.dev>
References: <52419@nixpkgs.nixlore.dev> <52419.patch.351306304935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52419#discussion_r243727168
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
> @@ -22,6 +22,7 @@ let
>    rpath = lib.concatStringsSep ":" [
>      atomEnv.libPath
>      "${lib.makeLibraryPath [gtk2]}"
> +    "${lib.makeLibraryPath [at_spi2_atk]}"
>      "${lib.makeLibraryPath [libsecret]}/libsecret-1.so.0"
>      "${lib.makeLibraryPath [libXScrnSaver]}/libXss.so.1"
>      "${lib.makeLibraryPath [libxkbfile]}/libxkbfile.so.1"

I wonder why there are absolute paths to files here. the rpath usually contain directories.
