From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Fri, 02 Aug 2019 18:00:46 +0000
Message-ID: <64047.rc310238929@nixpkgs.nixlore.dev>
In-Reply-To: <64047.rc309940536@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev> <64047.rc309940536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#discussion_r310238929
X-GitHub-Login: veprbl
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

Okay, so my explanation was wrong. The `callPackage` will also substitute arguments from `pkgs`, but `self` (`pythonPackages`) takes priority. And, indeed we already have `pkgconfig` attribute in `pythonPackages`, but we don't want to get the "pkgconfig" python package, we want just the regular pkgconfig. And this is why we need to explicitly state that it must come from `pkgs`.
