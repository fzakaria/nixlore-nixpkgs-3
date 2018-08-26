From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dex: 0.7 -> 0.8.0
Date: Sun, 26 Aug 2018 12:50:41 +0000
Message-ID: <45639.rc212825230@nixpkgs.nixlore.dev>
In-Reply-To: <45639@nixpkgs.nixlore.dev>
References: <45639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45639#discussion_r212825230
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2063,7 +2063,9 @@ with pkgs;
>      gtk = gtk3;
>    };
>  
> -  dex = callPackage ../tools/X11/dex { };
> +  dex = callPackage ../tools/X11/dex {
> +    sphinx = python3Packages.sphinx;

This is not necessary, see comments above.
