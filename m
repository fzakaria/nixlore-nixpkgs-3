From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hy: 0.17.0 -> 0.18.0
Date: Wed, 22 Apr 2020 05:12:41 +0000
Message-ID: <84661.rc412674832@nixpkgs.nixlore.dev>
In-Reply-To: <84661.rc408445117@nixpkgs.nixlore.dev>
References: <84661@nixpkgs.nixlore.dev> <84661.rc408445117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84661#discussion_r412674832
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/hy/default.nix b/pkgs/development/interpreters/hy/default.nix
> @@ -1,23 +1,33 @@
> [...]
>    ];
>  
> +  checkPhase = ''
> +    PATH=$out/bin:$PATH pytest
> +  '';
> +
> +  # Hy does not include tests in the source distribution from PyPI, so skip testing.
> +  doCheck = false;

Ideally there would be unit tests, but some packages I've reviewed only have integration tests, or no tests at all. 

But I would prefer to have unit tests
