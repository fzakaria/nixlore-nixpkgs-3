From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnnl: init at 1.0.2
Date: Sat, 07 Sep 2019 21:24:17 +0000
Message-ID: <68014.rc321983820@nixpkgs.nixlore.dev>
In-Reply-To: <68014.rc321939193@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev> <68014.rc321939193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014#discussion_r321983820
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mkldnn/default.nix b/pkgs/development/libraries/mkldnn/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, cmake, substituteAll, bash, autoPatchelfHook }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "mkldnn";

I doubt people are aware of this -- pytorch build flags are also hardcoded to MKLDNN. I would expect the right move is to do as you suggest and also include a top-level alias to mkldnn so that this is backwards compatible.
