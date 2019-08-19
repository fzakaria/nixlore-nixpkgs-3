From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.easysnmp: init at 0.2.5; python3Packages.poster3: init at 0.8.1
Date: Mon, 19 Aug 2019 18:51:39 +0000
Message-ID: <66645.rc315359949@nixpkgs.nixlore.dev>
In-Reply-To: <66645.rc314396998@nixpkgs.nixlore.dev>
References: <66645@nixpkgs.nixlore.dev> <66645.rc314396998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66645#discussion_r315359949
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/easysnmp/default.nix b/pkgs/development/python-modules/easysnmp/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  patches = [./easysnmp.patch];
> +
> +  buildPhase = ''
> +    python setup.py build --basedir=${pkgs.net_snmp}/bin
> +  '';
> +
> +  installPhase= ''

Doing so causes the following:
```
/nix/store/f74zj9535vgk9nlrskk1qgk3v6m7w6n4-stdenv-linux/setup: line 1324: pushd: dist: No such file or directory
```
