From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pysrt: init at 1.1.1
Date: Sat, 20 May 2017 07:24:35 +0000
Message-ID: <25884.rc117604036@nixpkgs.nixlore.dev>
In-Reply-To: <25884.patch.610c27ca64ec@nixpkgs.nixlore.dev>
References: <25884@nixpkgs.nixlore.dev> <25884.patch.610c27ca64ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25884#discussion_r117604036
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9148,6 +9148,24 @@ in {
>      };
>    };
>  
> +  pysrt = buildPythonApplication rec {

Please read: https://github.com/nixos-users/wiki/wiki/Python-libraries#contribution-guidelines
regarding adding packages directly `pkgs/top-level/python-packages.nix`. Also `buildPythonPackage` should be used here instead of `buildPythonApplication`.
