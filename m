From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix FreeCAD build 19.03
Date: Sun, 24 Mar 2019 17:40:12 +0000
Message-ID: <57879.rc268444332@nixpkgs.nixlore.dev>
In-Reply-To: <57879.rc268359033@nixpkgs.nixlore.dev>
References: <57879@nixpkgs.nixlore.dev> <57879.rc268359033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57879#discussion_r268444332
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pivy/default.nix b/pkgs/development/python-modules/pivy/default.nix
> @@ -16,8 +16,12 @@ buildPythonPackage rec {
>      sha256 = "18n14ha2d3j3ghg2f2aqnf2mks94nn7ma9ii7vkiwcay93zm82cf";
>    };
>  
> +  nativeBuildInputs = with pkgs; [
> +    swig1 coin3d soqt

Afaik, `swig` is only used at build time whereas the other two are runtime dependencies. Hence `coin3d` and `soqt` should definitely be in `buildInputs`. After looking at this further I think it is required to also put them in `nativeBuildInputs` because `coin-config` `soqt-config` are called at build time.
