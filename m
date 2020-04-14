From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.stgit: Fix broken package.
Date: Tue, 14 Apr 2020 12:39:49 +0000
Message-ID: <84198.rc408102939@nixpkgs.nixlore.dev>
In-Reply-To: <84198.patch.da26ed403adb@nixpkgs.nixlore.dev>
References: <84198@nixpkgs.nixlore.dev> <84198.patch.da26ed403adb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84198#discussion_r408102939
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/stgit/default.nix b/pkgs/applications/version-management/git-and-tools/stgit/default.nix
> @@ -1,11 +1,11 @@
> [...]
>  let
>    name = "stgit-${version}";
>    version = "0.22";
>  in
> -stdenv.mkDerivation {
> -  inherit name;
> +python3Packages.buildPythonApplication rec {
> +   inherit name;

can you instead use `pname` and `version` attributes?
