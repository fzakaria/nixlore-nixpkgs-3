From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.caiman: init at 1.6.4
Date: Wed, 11 Dec 2019 08:18:59 +0000
Message-ID: <75482.rc356453109@nixpkgs.nixlore.dev>
In-Reply-To: <75482.patch.5e5e7cd0451c@nixpkgs.nixlore.dev>
References: <75482@nixpkgs.nixlore.dev> <75482.patch.5e5e7cd0451c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75482#discussion_r356453109
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdmf/default.nix b/pkgs/development/python-modules/hdmf/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  # pynwb depends on 1.3.3. 1.4 does not work
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0r3wj5pifhzfa773lnkl7garc18svfvpk5y5p0d0ww4xc2hab1k1";
> +  };
> +
> +  checkInputs = [ unittest2 ];

part of std library for python3
```suggestion
  checkInputs = lib.optionals isPy27 [ unittest2 ];
```
