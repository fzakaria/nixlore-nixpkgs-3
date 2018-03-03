From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Eduvpn client: init at 1.0.1
Date: Sat, 03 Mar 2018 14:05:56 +0000
Message-ID: <36122.rc172017937@nixpkgs.nixlore.dev>
In-Reply-To: <36122.patch.eb4f3d106457@nixpkgs.nixlore.dev>
References: <36122@nixpkgs.nixlore.dev> <36122.patch.eb4f3d106457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36122#discussion_r172017937
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -21199,6 +21199,8 @@ EOF
>      };
>    };
>  
> +  eduvpn-client = callPackage ../applications/networking/python-eduvpn-client { };

If we want this to live inside `pythonPackages`, then `default.nix` would need to be moved to `developments/python-modules/eduvpn-client` and the python dependencies would have to be specified as arguments.
However, I think if the API is not used we shouldn't have it inside `pythonPackages`. The package supporting multiple python versions isn't an arguments because we can simply override `pythonPackages = python3Packages`.
