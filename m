From: "cybre-finn" <cybre-finn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej-bin: init at 414
Date: Tue, 30 Apr 2019 11:49:37 +0000
Message-ID: <59718.rc279718514@nixpkgs.nixlore.dev>
In-Reply-To: <59718.rc279715480@nixpkgs.nixlore.dev>
References: <59718@nixpkgs.nixlore.dev> <59718.rc279715480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59718#discussion_r279718514
X-GitHub-Login: cybre-finn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16617,9 +16617,11 @@ in
>    bluefish = callPackage ../applications/editors/bluefish {
>      gtk = gtk3;
>    };
> -
> +  
>    bluejeans = callPackage ../applications/networking/browsers/mozilla-plugins/bluejeans { };
>  
> +  bluej-bin = callPackage ../applications/editors/bluej-bin { };

Will fix this, but let me note:

> We have a bad habit of not building java applications ourselves in nixpkgs (which would be nice to fix some day...) so what you've done is fine.

This is exactly why I named this -bin - as propaganda against the bad habit. I guess there is no motivation to check back on from-source build of this package otherwise.
