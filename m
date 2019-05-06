From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.seabreeze: init at 0.6.0
Date: Mon, 06 May 2019 12:45:47 +0000
Message-ID: <61047.rc281169314@nixpkgs.nixlore.dev>
In-Reply-To: <61047.patch.cb4ff8c8835b@nixpkgs.nixlore.dev>
References: <61047@nixpkgs.nixlore.dev> <61047.patch.cb4ff8c8835b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61047#discussion_r281169314
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seabreeze/default.nix b/pkgs/development/python-modules/seabreeze/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +## Usage
> +# In NixOS, simply add the `udev` multiple output to services.udev.packages:
> +#   services.udev.packages = [ pkgs.python3Packages.seabreeze.udev ];
> +
> +python3Packages.buildPythonPackage rec {
> +  pname = "seabreeze";
> +  version = "v0.6.0";

It's not actually `v0.6.0`. You're fetching the latest commit.
Please adapt this according to the [manual](https://nixos.org/nixpkgs/manual/#sec-package-naming).
