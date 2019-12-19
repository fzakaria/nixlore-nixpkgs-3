From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hplip: python2 -> python3
Date: Thu, 19 Dec 2019 01:51:01 +0000
Message-ID: <75910.rc359653869@nixpkgs.nixlore.dev>
In-Reply-To: <75910.patch.821d50e3042e@nixpkgs.nixlore.dev>
References: <75910@nixpkgs.nixlore.dev> <75910.patch.821d50e3042e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75910#discussion_r359653869
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
> @@ -68,7 +68,7 @@ python2Packages.buildPythonApplication {
>      pkgconfig
>    ];
>  
> -  pythonPath = with python2Packages; [
> +  pythonPath = with python3Packages; [
>      dbus
>      pillow
>      pygobject2

Does this really use old pygobject bindings? I feel like this dependency would be really out of date (something something 2010)
