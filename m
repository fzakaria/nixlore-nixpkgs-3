From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deluge: 1.1.11 -> 2.0.3
Date: Wed, 10 Jul 2019 11:05:17 +0000
Message-ID: <64542.rc302007563@nixpkgs.nixlore.dev>
In-Reply-To: <64542.patch.11d8ec978210@nixpkgs.nixlore.dev>
References: <64542@nixpkgs.nixlore.dev> <64542.patch.11d8ec978210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64542#discussion_r302007563
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2464,7 +2464,8 @@ in
>    ddrutility = callPackage ../tools/system/ddrutility { };
>  
>    deluge = callPackage ../applications/networking/p2p/deluge {
> -    pythonPackages = python2Packages;
> +    pythonPackages = python3Packages;
> +    libtorrentRasterbar = libtorrentRasterbar.override { python = python3; };

probably better to perform this override inside the deluge expression to ensure the same python is always used.
