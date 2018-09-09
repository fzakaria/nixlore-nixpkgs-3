From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra.xf86videodummy: init at 0.3.8
Date: Sun, 09 Sep 2018 16:58:53 +0000
Message-ID: <43562.rc216162700@nixpkgs.nixlore.dev>
In-Reply-To: <43562.patch.73cabebdd19a@nixpkgs.nixlore.dev>
References: <43562@nixpkgs.nixlore.dev> <43562.patch.73cabebdd19a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43562#discussion_r216162700
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
> @@ -10,6 +10,8 @@ with lib;
>  
>  let
>    inherit (python2Packages) cython buildPythonApplication;
> +
> +  xf86videodummy = callPackage ./xf86-video-dummy { };
>  in buildPythonApplication rec {
>    name = "xpra-${version}";

For buildPythonApplication, we typically use pname here and let name be generated automatically: `pname = "xpra";`
