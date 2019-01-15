From: "MaskRay" <MaskRay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccls: init at 0.20181225.7
Date: Tue, 15 Jan 2019 15:32:06 +0000
Message-ID: <53888.rc247939423@nixpkgs.nixlore.dev>
In-Reply-To: <53888.patch.ca6153175034@nixpkgs.nixlore.dev>
References: <53888@nixpkgs.nixlore.dev> <53888.patch.ca6153175034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53888#discussion_r247939423
X-GitHub-Login: MaskRay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccls/default.nix b/pkgs/development/tools/misc/ccls/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv, fetchFromGitHub, makeWrapper
> +, cmake, llvmPackages, rapidjson }:
> +
> +stdenv.mkDerivation rec {
> +  name    = "ccls-${version}";
> +  version = "0.20181225.6";

Sorry but if it didn't bother you much, could you please use the tag 0.20181225.7 ?

0.20181225.6 may cause unpleasant log lines in vscode and coc.nvim. https://github.com/MaskRay/ccls/issues/205
