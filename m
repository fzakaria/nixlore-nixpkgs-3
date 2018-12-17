From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: fix rpath for native modules
Date: Mon, 17 Dec 2018 03:57:15 +0000
Message-ID: <52419.rc242020523@nixpkgs.nixlore.dev>
In-Reply-To: <52419.patch.351306304935@nixpkgs.nixlore.dev>
References: <52419@nixpkgs.nixlore.dev> <52419.patch.351306304935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52419#discussion_r242020523
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
> @@ -22,6 +22,7 @@ let
>    rpath = lib.concatStringsSep ":" [
>      atomEnv.libPath
>      "${lib.makeLibraryPath [gtk2]}"
> +    "${lib.makeLibraryPath [at_spi2_atk]}"

This seems to be necessary for a correct RPATH patch? If I don't add it there, ldd outputs multiple libatk-bridge-2.0.so.0 entries.
