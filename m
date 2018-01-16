From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] pythonPackages.nipype: 0.10.0 -> 0.14.0
Date: Tue, 16 Jan 2018 07:43:03 +0000
Message-ID: <33916.rc161678195@nixpkgs.nixlore.dev>
In-Reply-To: <33916.patch.5a6148f8b47b@nixpkgs.nixlore.dev>
References: <33916@nixpkgs.nixlore.dev> <33916.patch.5a6148f8b47b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33916#discussion_r161678195
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6196,6 +6196,26 @@ in {
>      };
>    };
>  
> +  prov = buildPythonPackage rec {

Please do not add new packages directly to this file, but store them in `python-modules` and only reference them here as described in the header of this file.
