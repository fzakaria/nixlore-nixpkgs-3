From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages.nix: cleanup, remove `res.` (next stage super)
Date: Sun, 08 Aug 2021 15:00:03 +0000
Message-ID: <56119.rc684787668@nixpkgs.nixlore.dev>
In-Reply-To: <56119.rc258768284@nixpkgs.nixlore.dev>
References: <56119@nixpkgs.nixlore.dev> <56119.rc258768284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56119#discussion_r684787668
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4823,27 +4823,29 @@ in
>  
>    phodav = callPackage ../tools/networking/phodav { };
>  
> -  pinentry = callPackage ../tools/security/pinentry {
> +  pinentry-real = callPackage ../tools/security/pinentry {

This has been replaced by a multiple outputs on a single derivation. While that's horrible for _derivation_ closure size and rebuilds, it makes this discussion irrelevant for now.
