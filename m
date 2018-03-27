From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Cross-platform "unixtools"
Date: Tue, 27 Mar 2018 17:45:44 +0000
Message-ID: <37840.rc177512732@nixpkgs.nixlore.dev>
In-Reply-To: <37840.rc177510098@nixpkgs.nixlore.dev>
References: <37840@nixpkgs.nixlore.dev> <37840.rc177510098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37840#discussion_r177512732
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13096,16 +13086,14 @@ with pkgs;
>      })
>      else if stdenv.isLinux
>      then utillinuxMinimal
> -    else null;
> +    else libossp_uuid;

I'll probably just remove this and put it in another PR.
