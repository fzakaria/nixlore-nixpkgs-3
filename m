From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.caiman: init at 1.6.4
Date: Wed, 11 Dec 2019 08:20:42 +0000
Message-ID: <75482.rc356453776@nixpkgs.nixlore.dev>
In-Reply-To: <75482.patch.29c87f7580ec@nixpkgs.nixlore.dev>
References: <75482@nixpkgs.nixlore.dev> <75482.patch.29c87f7580ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75482#discussion_r356453776
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynwb/default.nix b/pkgs/development/python-modules/pynwb/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      --replace "six==1.12.0" "six"
> +    rm tests/build_fake_data.py
> +    rm tests/build_fake_extension.py
> +  '';
> +
> +  # doCheck = false;
> +
> +  checkInputs = [ unittest2 ];

```suggestion
  checkInputs = lib.optionals isPy27 [ unittest2 ];
```
