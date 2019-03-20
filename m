From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.joblib: 0.12.4 -> 0.13.2
Date: Wed, 20 Mar 2019 10:47:42 +0000
Message-ID: <57176.rc267278679@nixpkgs.nixlore.dev>
In-Reply-To: <57176.patch.225bd7734049@nixpkgs.nixlore.dev>
References: <57176@nixpkgs.nixlore.dev> <57176.patch.225bd7734049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57176#discussion_r267278679
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/joblib/default.nix b/pkgs/development/python-modules/joblib/default.nix
> @@ -10,21 +11,31 @@
> [...]
> +      sha256 = "0b381d1jzbn6ymj9r859ijk4yk9sd00giv51nqwzbbcmpv17kdas";
> +    })
> +  ];
> +
>    checkInputs = [ sphinx numpydoc pytest ];
>    propagatedBuildInputs = [ python-lz4 ];
>  
> +  # test_disk_used is broken

I don't see any failure of this test over at https://github.com/NixOS/nixpkgs/pull/57906. Are you sure it needs to be disabled?
