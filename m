From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix FreeCAD build 19.03
Date: Sun, 24 Mar 2019 14:43:22 +0000
Message-ID: <57879.rc268437074@nixpkgs.nixlore.dev>
In-Reply-To: <57879.rc268359033@nixpkgs.nixlore.dev>
References: <57879@nixpkgs.nixlore.dev> <57879.rc268359033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57879#discussion_r268437074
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

My intuition is that both, coin3d and soqt, don't belong into `nativeBuildInputs` but `buildInputs`. If that works, I guess we can leave it as is.
However, we should eventually bring pivy up to date and maybe try running the tests as in https://github.com/FreeCAD/pivy/blob/0.6.4/.travis.yml#L20.
