From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termonad: Add wrapper
Date: Tue, 20 Nov 2018 02:44:41 +0000
Message-ID: <50810.rc234853292@nixpkgs.nixlore.dev>
In-Reply-To: <50810.rc234852513@nixpkgs.nixlore.dev>
References: <50810@nixpkgs.nixlore.dev> <50810.rc234852513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50810#discussion_r234853292
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6483,6 +6483,11 @@ with pkgs;
>  
>    rush = callPackage ../shells/rush { };
>  
> +  termonad = callPackage ../shells/termonad {

Also, I think this should maybe be called `termonad-with-packages` (to match the `xmonad-with-packages` derivation).

Or, maybe keep this as `termonad` and at some point try to get `xmonad-with-packages` to be called just `xmonad`.  I think this would be the better solution, but there will probably be some pushback from people who have been using `xmonad-with-packages` for a long time.
