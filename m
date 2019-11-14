From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackage.ovirt-engine-sdk: init at 4.3.3
Date: Thu, 14 Nov 2019 01:20:10 +0000
Message-ID: <73372.rc346086146@nixpkgs.nixlore.dev>
In-Reply-To: <73372.patch.05a12e678c2f@nixpkgs.nixlore.dev>
References: <73372@nixpkgs.nixlore.dev> <73372.patch.05a12e678c2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73372#discussion_r346086146
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ovirt-engine-sdk/default.nix b/pkgs/development/python-modules/ovirt-engine-sdk/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    pycurl 
> +    six 
> +    enum34
> +    pkgs.libxml2
> +  ];
> +
> +  prePatch = ''
> +    substituteInPlace setup.py --replace "/usr/include/libxml2" "${pkgs.libxml2.dev}/include/libxml2"

in case dev output gets removed (unlikely)
```suggestion
    substituteInPlace setup.py --replace "/usr/include/libxml2" "${lib.getDev libxml2}/include/libxml2"
```
