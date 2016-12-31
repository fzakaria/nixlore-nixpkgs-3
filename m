From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing-gtk: 0.6.3 -> 0.9.2.3
Date: Sat, 31 Dec 2016 12:27:22 +0000
Message-ID: <21446.rc94273003@nixpkgs.nixlore.dev>
In-Reply-To: <21446.rc94257330@nixpkgs.nixlore.dev>
References: <21446@nixpkgs.nixlore.dev> <21446.rc94257330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21446#discussion_r94273003
X-GitHub-Login: jokogr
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

Thanks, I have just removed it.
