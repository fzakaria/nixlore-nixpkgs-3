From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.seabreeze: init at 0.6.0
Date: Tue, 07 May 2019 21:17:36 +0000
Message-ID: <61047.rc281833383@nixpkgs.nixlore.dev>
In-Reply-To: <61047.patch.cb4ff8c8835b@nixpkgs.nixlore.dev>
References: <61047@nixpkgs.nixlore.dev> <61047.patch.cb4ff8c8835b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61047#discussion_r281833383
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seabreeze/default.nix b/pkgs/development/python-modules/seabreeze/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $udev/lib/udev/rules.d
> +    cp misc/10-oceanoptics.rules $udev/lib/udev/rules.d/10-oceanoptics.rules
> +  '';
> +
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ python3Packages.pyusb python3Packages.numpy ];

```suggestion
  propagatedBuildInputs = [ 
    pyusb
    numpy
  ];
```
