From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pybind11: 2.2.2 -> 2.2.4
Date: Wed, 13 Feb 2019 23:13:30 +0000
Message-ID: <54792.rc256630831@nixpkgs.nixlore.dev>
In-Reply-To: <54792.patch.35a773352935@nixpkgs.nixlore.dev>
References: <54792@nixpkgs.nixlore.dev> <54792.patch.35a773352935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54792#discussion_r256630831
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pybind11/default.nix b/pkgs/development/libraries/pybind11/default.nix
> @@ -1,23 +1,27 @@
> [...]
>      repo = "pybind11";
>      rev = "v${version}";
> -    sha256 = "0x71i1n5d02hjbdcnkscrwxs9pb8kplmdpqddhsimabfp84fip48";
> +    sha256 = "0pa79ymcasv8br5ifbx7878id5py2jpjac3i20cqxr6gs9l6ivlv";
>    };
>  
>    nativeBuildInputs = [ cmake ];
> +  checkInputs = with python.pkgs; [ catch eigen pytest numpy scipy];

```suggestion
  checkInputs = with python.pkgs; [ catch eigen pytest numpy scipy ];
```
