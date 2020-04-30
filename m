From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Thu, 30 Apr 2020 09:23:21 +0000
Message-ID: <86376.rc417874976@nixpkgs.nixlore.dev>
In-Reply-To: <86376.rc417869916@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.rc417869916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r417874976
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/joker/default.nix b/pkgs/development/interpreters/joker/default.nix
> @@ -11,7 +11,7 @@ buildGoModule rec {
>      sha256 = "03lbvxmkn0rr7yv7kj6c4dh4zayiwbhrkqbz2m22dw568rjbp8az";
>    };
>  
> -  modSha256 = "1mylgim9nm0v5wybgzi74nqzmvzwzws0027wzl86dbj5id83ab9v";

Yes. However having a `vendorSha256` would be cleaner since it's allow us to implement the `vendorSha256 = null;` case, as `modSha256 = null;` is already in use. Also it allows to set both for migration from the old sum to the new sum.
