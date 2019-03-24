From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix FreeCAD build 19.03
Date: Sun, 24 Mar 2019 18:01:05 +0000
Message-ID: <57879.rc268445126@nixpkgs.nixlore.dev>
In-Reply-To: <57879.rc268359033@nixpkgs.nixlore.dev>
References: <57879@nixpkgs.nixlore.dev> <57879.rc268359033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57879#discussion_r268445126
X-GitHub-Login: timor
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

Done
