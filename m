From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] syncthing: Add discovery/relay servers, improve build
Date: Thu, 15 Feb 2018 07:36:58 +0000
Message-ID: <34831.rc168396925@nixpkgs.nixlore.dev>
In-Reply-To: <34831.rc168388196@nixpkgs.nixlore.dev>
References: <34831@nixpkgs.nixlore.dev> <34831.rc168388196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34831#discussion_r168396925
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
> @@ -1,57 +1,99 @@
> [...]
> -    mkdir -p src/github.com/syncthing
> -    ln -s $(pwd) src/github.com/syncthing/syncthing
> -    export GOPATH=$(pwd)
> +      meta = with lib; {
> +        homepage = https://www.syncthing.net/;
> +        description = "Open Source Continuous File Synchronization";
> +        license = licenses.mpl20;
> +        maintainers = with maintainers; [ pshendry joko peterhoeg ];

Absolutely! We need all the maintainers we can get.
