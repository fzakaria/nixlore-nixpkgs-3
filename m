From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trash-cli: enable darwin build
Date: Mon, 11 Jun 2018 16:01:38 +0000
Message-ID: <41847.rc194457535@nixpkgs.nixlore.dev>
In-Reply-To: <41847.rc194453743@nixpkgs.nixlore.dev>
References: <41847@nixpkgs.nixlore.dev> <41847.rc194453743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41847#discussion_r194457535
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trash-cli/default.nix b/pkgs/tools/misc/trash-cli/default.nix
> @@ -19,7 +17,8 @@ python3Packages.buildPythonApplication rec {
>      (substituteAll {
>        src = ./nix-paths.patch;
>        df = "${coreutils}/bin/df";
> -      libc = "${stdenv.cc.libc.out}/lib/libc.so.6";
> +      libc = let ext = if stdenv.isDarwin then ".dylib" else ".so.6";

Very weird never mind then!
