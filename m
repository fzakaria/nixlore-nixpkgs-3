From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynagsystemd: init at 1.2.0 and dependencies
Date: Sun, 29 Dec 2019 13:48:50 +0000
Message-ID: <76641.rc361851249@nixpkgs.nixlore.dev>
In-Reply-To: <76641.rc361851108@nixpkgs.nixlore.dev>
References: <76641@nixpkgs.nixlore.dev> <76641.rc361851108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76641#discussion_r361851249
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nagiosplugin/default.nix b/pkgs/development/python-modules/nagiosplugin/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "1.3.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1vr3zy0zfvbrqc4nf81zxv4gs2q82sv5sjamdm4573ld529mk2nv";
> +  };
> +
> +  buildInputs = [ twine ];

it is a build time dependency only: https://github.com/mpounsett/nagiosplugin/blob/master/requirements_build.txt
