From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Fri, 11 Jan 2019 00:22:38 +0000
Message-ID: <53782.rc246969112@nixpkgs.nixlore.dev>
In-Reply-To: <53782.patch.e9e7c08ca6b0@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.patch.e9e7c08ca6b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r246969112
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-music-utils/default.nix b/pkgs/development/python-modules/google-music-utils/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, audio-metadata, multidict, wrapt
> +, pytest
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "google-music-utils";
> +  version = "1.1.1";
> +

Need to leverage `disabled` parameter for constrained python interpreter versions https://github.com/thebigmunch/google-music-utils/blob/07303b8f67575536adb2ed25023ce1ae52e97cea/pyproject.toml#L20
