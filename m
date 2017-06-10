From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grammalecte: init at v0.5.17
Date: Sat, 10 Jun 2017 21:34:31 +0000
Message-ID: <26505.rc121266894@nixpkgs.nixlore.dev>
In-Reply-To: <26505.patch.6184f39a0f99@nixpkgs.nixlore.dev>
References: <26505@nixpkgs.nixlore.dev> <26505.patch.6184f39a0f99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26505#discussion_r121266894
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7126,6 +7126,30 @@ in {
>      };
>    };
>  
> +  grammalecte = buildPythonPackage rec {

This looks like an application and not a python library to me. If this is the case please move it out of `python-packages.nix` into its own file and reference it in `pkgs/top-level/all-packages.nix`
