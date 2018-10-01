From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra.xf86videodummy: init at 0.3.8
Date: Mon, 01 Oct 2018 00:03:07 +0000
Message-ID: <43562.rc221478525@nixpkgs.nixlore.dev>
In-Reply-To: <43562.rc216162632@nixpkgs.nixlore.dev>
References: <43562@nixpkgs.nixlore.dev> <43562.rc216162632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43562#discussion_r221478525
X-GitHub-Login: numinit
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

I'll get rid of the top-level package. It seems like we have too much stuff on the top level; users can use something like `xpra.xf86-video-dummy` if they want this package.
