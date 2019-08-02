From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Fri, 02 Aug 2019 18:36:28 +0000
Message-ID: <64047.rc310251703@nixpkgs.nixlore.dev>
In-Reply-To: <64047.rc309940536@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev> <64047.rc309940536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#discussion_r310251703
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4660,6 +4660,11 @@ in {
>      inherit (pkgs) pkgconfig;
>    };
>  
> +  wxPython_4_0 = callPackage ../development/python-modules/wxPython/4.0.nix {
> +    inherit (pkgs) pkgconfig;

Correct, you should be able to import something like "tree", even though it doesnt exist in top-level/python-modules.nix, because it inherits from pkgs. However, if you do something like "docker" you'll get `pythonPackages.docker` instead of `./nixpkgs -A docker` due to how callPackage prioritizes overlapping attrs.
