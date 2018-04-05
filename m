From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pywal: init at 2.0.5
Date: Thu, 05 Apr 2018 13:27:51 +0000
Message-ID: <38443.rc179461140@nixpkgs.nixlore.dev>
In-Reply-To: <38443.r109708294@nixpkgs.nixlore.dev>
References: <38443@nixpkgs.nixlore.dev> <38443.r109708294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38443#discussion_r179461140
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/pywal/default.nix b/pkgs/misc/pywal/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +let
> +  py = pkgs.python36Packages;
> +in py.buildPythonPackage rec {
> +  name = "pywal";
> +  version = "2.0.4";
> +  src = builtins.fetchTarball {
> +    url = "https://github.com/dylanaraps/pywal/archive/${version}.tar.gz";
> +  };

Use `fetchFromGitHub` here and add a checksum.
