From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Fri, 11 Jan 2019 00:14:46 +0000
Message-ID: <53782.rc246967858@nixpkgs.nixlore.dev>
In-Reply-To: <53782.patch.e27bef23f133@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.patch.e27bef23f133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r246967858
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-music-proto/default.nix b/pkgs/development/python-modules/google-music-proto/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, pendulum
> +, protobuf
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "google-music-proto";
> +  version = "2.1.2";
> +

Needs `disabled` for constrained python interpreter versions https://github.com/thebigmunch/google-music-proto/blob/3f7f81cced963a01bc9dfbbc7cd44ca6092c3aa9/pyproject.toml#L20
