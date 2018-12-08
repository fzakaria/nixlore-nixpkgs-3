From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.robotframework-selenium2library: 1.6.0 -> 3.0.0
Date: Sat, 08 Dec 2018 16:02:34 +0000
Message-ID: <51731.rc240008642@nixpkgs.nixlore.dev>
In-Reply-To: <51731.rc240008400@nixpkgs.nixlore.dev>
References: <51731@nixpkgs.nixlore.dev> <51731.rc240008400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51731#discussion_r240008642
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework-selenium2library/default.nix b/pkgs/development/python-modules/robotframework-selenium2library/default.nix
> @@ -1,29 +1,22 @@
> [...]
>      inherit pname version;
> -    sha256 = "1asdwrpb4s7q08bx641yrh3yicgba14n3hxmsqs58mqf86ignwly";
> +    sha256 = "2a8e942b0788b16ded253039008b34d2b46199283461b294f0f41a579c70fda7";
>    };
>  
> -  # error: invalid command 'test'
> -  #doCheck = false;
> +  # no tests included in PyPI tarball

That's probably because with 3.0.0 `robotframework-selenium2library` [has become](https://github.com/robotframework/Selenium2Library/blob/b4af8d0015727d05831aa7a397b78d01c142ac4e/src/Selenium2Library/__init__.py#L38)
> just a thin wrapper to SeleniumLibrary that eases with transitioning to the new project
