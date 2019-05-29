From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vnote: init at 2.5
Date: Wed, 29 May 2019 10:08:15 +0000
Message-ID: <61979.rc288491021@nixpkgs.nixlore.dev>
In-Reply-To: <61979.rc288227518@nixpkgs.nixlore.dev>
References: <61979@nixpkgs.nixlore.dev> <61979.rc288227518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61979#discussion_r288491021
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23750,6 +23750,8 @@ in
>  
>    ib-controller = callPackage ../applications/office/ib/controller { jdk=oraclejdk8; };
>  
> +  vnote = libsForQt5.callPackage ../applications/office/vnote { };

@bignaux @aanderse is right, `libsForQt5.callPackage` should be used, see https://github.com/NixOS/nixpkgs/commit/c1fc4af9ae25998888495cdc8b6d98fc2ec9474d#diff-3eb84388c85d0e30eb96e87f220e6e8fR11 and https://github.com/NixOS/nixpkgs/pull/23239#issuecomment-334124110.
