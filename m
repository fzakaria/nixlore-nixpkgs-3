From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modemmanager: 1.7.990 -> 1.10.0
Date: Fri, 15 Mar 2019 13:40:31 +0000
Message-ID: <57689.rc265984206@nixpkgs.nixlore.dev>
In-Reply-To: <57689.rc265960171@nixpkgs.nixlore.dev>
References: <57689@nixpkgs.nixlore.dev> <57689.rc265960171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57689#discussion_r265984206
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libqmi/default.nix b/pkgs/development/libraries/libqmi/default.nix
> @@ -1,23 +1,36 @@
> [...]
> +    sha256 = "09w20dsgr16bgbqw5ds7r6j2s6ihwyalh9zpbjhcn7cvm0afbwgi";
>    };
>  
>    outputs = [ "out" "dev" "devdoc" ];
>  
> -  preBuild = ''
> +  preConfigure = ''
>      patchShebangs .

Only files I see that might need this are
* https://gitlab.freedesktop.org/mobile-broadband/libmbim/blob/master/build-aux/mbim-codegen/mbim-codegen
* https://gitlab.freedesktop.org/mobile-broadband/libqmi/blob/master/build-aux/qmi-codegen/qmi-codegen
* https://gitlab.freedesktop.org/mobile-broadband/libqmi/blob/master/utils/qmidb/qmidb.py

Tried dropping it entirely and didn't have an issue building.
