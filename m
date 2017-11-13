From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] common-updater: use nix-prefetch-url to get new hash
Date: Mon, 13 Nov 2017 23:33:21 +0000
Message-ID: <31627.rc150697989@nixpkgs.nixlore.dev>
In-Reply-To: <31627.patch.9a12f24f57ba@nixpkgs.nixlore.dev>
References: <31627@nixpkgs.nixlore.dev> <31627.patch.9a12f24f57ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31627#discussion_r150697989
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/update-source-version b/pkgs/common-updater/scripts/update-source-version
> @@ -34,6 +34,20 @@ if [ -z "$drvName" -o -z "$oldVersion" ]; then
>      die "Couldn't evaluate name and version from '$attr.name'!"
>  fi
> 
> +if [ -z "$newVersion" ]; then
> +   # works for fetchFromGitHub & fetchgit
> +   url=$(nix-instantiate --eval --strict --expr "with import <nixpkgs> {}; if $attr ? src.meta.homepage then $attr.src.meta.homepage else $attr.src.url")

seems like I have reinvented the wheel, since I saw your comment too late.
