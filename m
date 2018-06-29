From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: nethack-x11 package created
Date: Fri, 29 Jun 2018 21:28:38 +0000
Message-ID: <42766.rc199284527@nixpkgs.nixlore.dev>
In-Reply-To: <42766.rc199174793@nixpkgs.nixlore.dev>
References: <42766@nixpkgs.nixlore.dev> <42766.rc199174793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42766#discussion_r199284527
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19568,6 +19568,10 @@ with pkgs;
>  
>    nethack = callPackage ../games/nethack { };
>  
> +  nethack-x11 = nethack.override {

@matthewbauer 
```
nethack-x11 = callPackage ../games/nethack { x11Mode = true; };
```
Perhaps it would be better?
