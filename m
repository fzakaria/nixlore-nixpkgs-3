From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] topydo: 0.9 -> 0.13
Date: Thu, 21 Sep 2017 22:26:21 +0000
Message-ID: <29649.rc140374672@nixpkgs.nixlore.dev>
In-Reply-To: <29649.patch.446f9c96f548@nixpkgs.nixlore.dev>
References: <29649@nixpkgs.nixlore.dev> <29649.patch.446f9c96f548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29649#discussion_r140374672
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -25804,29 +25804,7 @@ EOF
> [...]
> -
> -    meta = {
> -      description = "A cli todo application compatible with the todo.txt format";
> -      homepage = "https://github.com/bram85/topydo";
> -      license = licenses.gpl3;
> -    };
> -  };
> +  topydo = callPackage ../development/python-modules/topydo {};

Can you move this out of `pythonPackages` into `pkgs/top-level/all-packages.nix`? This does not not look like a python library to me. We only add libraries here, so they can be used with multiple python versions.
