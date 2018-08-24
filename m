From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vulkan: 1.1.77.0 -> 1.1.82.1
Date: Fri, 24 Aug 2018 17:37:04 +0000
Message-ID: <45195.rc212701715@nixpkgs.nixlore.dev>
In-Reply-To: <45195.rc212602802@nixpkgs.nixlore.dev>
References: <45195@nixpkgs.nixlore.dev> <45195.rc212602802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45195#discussion_r212701715
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/glslang/default.nix b/pkgs/development/compilers/glslang/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  stdenv.mkDerivation rec {
>    name = "glslang-git-${version}";
> -  version = "2018-06-21";
> +  version = "2018-08-16";
>  
>    src = fetchFromGitHub {
> -    owner = "KhronosGroup";
> +    owner = "lenny-lunarg";

Upstream forked to backport an important bugfix. See https://github.com/KhronosGroup/Vulkan-ValidationLayers/issues/252 for details. The source will be reverted in the next update.
