From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.seabreeze: init at 0.6.0
Date: Tue, 07 May 2019 21:16:58 +0000
Message-ID: <61047.rc281833181@nixpkgs.nixlore.dev>
In-Reply-To: <61047.patch.cb4ff8c8835b@nixpkgs.nixlore.dev>
References: <61047@nixpkgs.nixlore.dev> <61047.patch.cb4ff8c8835b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61047#discussion_r281833181
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seabreeze/default.nix b/pkgs/development/python-modules/seabreeze/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, python3Packages
> +}:
> +
> +## Usage
> +# In NixOS, simply add the `udev` multiple output to services.udev.packages:
> +#   services.udev.packages = [ pkgs.python3Packages.seabreeze.udev ];
> +
> +python3Packages.buildPythonPackage rec {

This is being called from `python-packages.nix` so all the `python3Packages` are in scope so you can reference them properly.

```suggestion
buildPythonPackage rec {
```

And `buildPythonPackage` and the like (`pyusb`) can be a proper argument above.
