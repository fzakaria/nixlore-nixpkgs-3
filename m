From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skrooge: 2.9.0 -> 2.10.5
Date: Mon, 22 Jan 2018 23:45:35 +0000
Message-ID: <34163.rc163105350@nixpkgs.nixlore.dev>
In-Reply-To: <34163.patch.2b1cd8f6d979@nixpkgs.nixlore.dev>
References: <34163@nixpkgs.nixlore.dev> <34163.patch.2b1cd8f6d979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34163#discussion_r163105350
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/skrooge/default.nix b/pkgs/applications/office/skrooge/default.nix
> @@ -24,6 +24,8 @@ mkDerivation rec {
>      kactivities karchive kguiaddons knotifyconfig krunner kwindowsystem libofx
>    ];
>  
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];

This is added automatically by cmake setup-hook. Don't add manually.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L52
