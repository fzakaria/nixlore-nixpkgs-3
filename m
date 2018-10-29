From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avldrums-lv2: init at 0.3.0
Date: Mon, 29 Oct 2018 23:55:30 +0000
Message-ID: <48896.rc229138199@nixpkgs.nixlore.dev>
In-Reply-To: <48896.patch.66f2591af047@nixpkgs.nixlore.dev>
References: <48896@nixpkgs.nixlore.dev> <48896.patch.66f2591af047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48896#discussion_r229138199
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -577,6 +577,8 @@ with pkgs;
>  
>    avfs = callPackage ../tools/filesystems/avfs { };
>  
> +  avldrums.lv2 = callPackage ../applications/audio/avldrums.lv2 { };

you cannot have a dot in an attribute name because nix will interpret that as the attibute `lv2` of the set `avldrums`, which doesn't make sense (that's why ofborg says zero builds). Please rename consistently to `avldrums-lv2` (or another acceptable name).
