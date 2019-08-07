From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update vulkan packages
Date: Wed, 07 Aug 2019 00:42:48 +0000
Message-ID: <66238.rc311329575@nixpkgs.nixlore.dev>
In-Reply-To: <66238.rc311327545@nixpkgs.nixlore.dev>
References: <66238@nixpkgs.nixlore.dev> <66238.rc311327545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66238#discussion_r311329575
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spirv-headers/default.nix b/pkgs/development/libraries/spirv-headers/default.nix
> @@ -1,13 +1,14 @@
>  { stdenv, fetchFromGitHub, cmake }:
> +
>  stdenv.mkDerivation rec {
> -  name = "spirv-headers-${version}";
> -  version = "2019.1"; # spirv-tools version whose DEPS file calls for this commit
> +  pname = "spirv-headers";
> +  version = "1.4.1";

LunarG seem to be adhering to SemVer, as long as a major version isn't publish, it should be compatible.

[It's about the vulkan-headers, but I think it's still relevant](https://www.lunarg.com/wp-content/uploads/2018/05/1.1-Compatibility-Statement_05_18.pdf)
