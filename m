From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eccodes: Provide python bindings
Date: Mon, 22 May 2017 14:29:54 +0000
Message-ID: <25992.rc117759001@nixpkgs.nixlore.dev>
In-Reply-To: <25992.patch.abdaf5a29077@nixpkgs.nixlore.dev>
References: <25992@nixpkgs.nixlore.dev> <25992.patch.abdaf5a29077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25992#discussion_r117759001
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6379,6 +6379,14 @@ in {
>      };
>    };
>  
> +  eccodes = if (isPy27) then
> +      (pkgs.eccodes.overrideDerivation (oldattrs: {

overrideAttrs
