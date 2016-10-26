From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irods: init at 4.2.0
Date: Wed, 26 Oct 2016 15:28:15 +0000
Message-ID: <19898.rc85150278@nixpkgs.nixlore.dev>
In-Reply-To: <19898.patch.146985e772e4@nixpkgs.nixlore.dev>
References: <19898@nixpkgs.nixlore.dev> <19898.patch.146985e772e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19898#discussion_r85150278
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6578,6 +6597,16 @@ in
>    boost155 = callPackage ../development/libraries/boost/1.55.nix { };
>    boost159 = callPackage ../development/libraries/boost/1.59.nix { };
>    boost160 = callPackage ../development/libraries/boost/1.60.nix { };
> +  boost160libcxx38 = callPackage ../development/libraries/boost/1.60.nix {

I don't think most people will need this, as it's an irods implementation detail. I'd put this expression inside your irods directory (and probably depend on `boost160` in your packages, then call `boost160.override { stdenv = ...; libiconv = ...; }`)
