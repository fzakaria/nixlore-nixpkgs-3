From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing-gtk: 0.6.3 -> 0.9.2.3
Date: Fri, 30 Dec 2016 20:54:17 +0000
Message-ID: <21446.rc94257330@nixpkgs.nixlore.dev>
In-Reply-To: <21446.patch.dc70cd102658@nixpkgs.nixlore.dev>
References: <21446@nixpkgs.nixlore.dev> <21446.patch.dc70cd102658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21446#discussion_r94257330
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -25053,19 +25053,28 @@ in {
> [...]
>  
>      disabled = isPy3k;
>  
> -    propagatedBuildInputs = with self; [ pkgs.syncthing dateutil pyinotify pkgs.libnotify pkgs.psmisc
> -      pygobject3 pkgs.gtk3 ];
> +    propagatedBuildInputs = with self; [ pkgs.syncthing dateutil pyinotify
> +      pkgs.libnotify
> +      (pkgs.librsvg.override rec { withGTK = true; })

you don't need rec here
