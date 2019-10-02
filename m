From: "ngerstle-cognite" <ngerstle-cognite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Wed, 02 Oct 2019 08:11:59 +0000
Message-ID: <68135.rc330419526@nixpkgs.nixlore.dev>
In-Reply-To: <68135.patch.88f65fca79f8@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev> <68135.patch.88f65fca79f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#discussion_r330419526
X-GitHub-Login: ngerstle-cognite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7911,7 +7936,11 @@ in
> [...]
>    };
>  
> -  go = go_1_12;
> +  go_1_13 = callPackage ../development/compilers/go/1.13.nix {
> +    inherit (darwin.apple_sdk.frameworks) Security Foundation;
> +  };
> +
> +  go = go_1_13;

It would be very nice to break this PR into two- one that introduces the go-1.13 version, and another (or several) to handle the migration of other packages.
Or if this PR is close to done, as indicated by @c00w, let's finish it up..
