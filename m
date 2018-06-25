From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Mon, 25 Jun 2018 18:55:23 +0000
Message-ID: <42060.rc197904930@nixpkgs.nixlore.dev>
In-Reply-To: <42060.rc197900892@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev> <42060.rc197900892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#discussion_r197904930
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12,25 +12,8 @@ with pkgs;
> [...]
>  {
>  
> -  # Allow callPackage to fill in the pkgs argument
>    inherit pkgs;
>  
> -
> -  # Override system. This is useful to build i686 packages on x86_64-linux.
> -  forceSystem = system: kernel: nixpkgsFun {

Awesome - there was one left for xbursttools that we can replace with nixpkgsCross.
