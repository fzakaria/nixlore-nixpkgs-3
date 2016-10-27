From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: use mkPythonDerivation
Date: Thu, 27 Oct 2016 10:29:11 +0000
Message-ID: <19882.rc85309257@nixpkgs.nixlore.dev>
In-Reply-To: <19882.rc85305996@nixpkgs.nixlore.dev>
References: <19882@nixpkgs.nixlore.dev> <19882.rc85305996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19882#discussion_r85309257
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
> @@ -47,32 +47,27 @@ in
> [...]
> -    qt4
>    ];
>  
>    nativeBuildInputs = [
>      pkgconfig
>    ];
>  
> -  pythonPath = with pythonPackages; [

`pythonPath` is deprecated, but we should double check before completely removing it.
