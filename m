From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] circus: fix incompatible dependency of python-circus
Date: Mon, 11 Nov 2019 10:21:08 +0000
Message-ID: <73199.rc344643323@nixpkgs.nixlore.dev>
In-Reply-To: <73199.rc344642988@nixpkgs.nixlore.dev>
References: <73199@nixpkgs.nixlore.dev> <73199.rc344642988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73199#discussion_r344643323
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2309,6 +2309,8 @@ in
>      buildGoModule = buildGo112Module;
>    };
>  
> +  circus = python3Packages.callPackage ../tools/networking/circus { };

without it `called without required argument 'buildPythonApplication'` appears
