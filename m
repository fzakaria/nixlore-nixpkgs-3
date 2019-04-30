From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej-bin: init at 414
Date: Tue, 30 Apr 2019 11:38:27 +0000
Message-ID: <59718.rc279715480@nixpkgs.nixlore.dev>
In-Reply-To: <59718.patch.c4d895e304c1@nixpkgs.nixlore.dev>
References: <59718@nixpkgs.nixlore.dev> <59718.patch.c4d895e304c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59718#discussion_r279715480
X-GitHub-Login: aanderse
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

You can probably just call this bluej as the non binary version isn't packaged, and if it were ever packaged it could be replaced.
