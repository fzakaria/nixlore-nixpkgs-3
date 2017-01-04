From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] flexget: 1.2.337 -> 2.8.17
Date: Wed, 04 Jan 2017 08:53:34 +0000
Message-ID: <21636.rc94546722@nixpkgs.nixlore.dev>
In-Reply-To: <21636.rc94541730@nixpkgs.nixlore.dev>
References: <21636@nixpkgs.nixlore.dev> <21636.rc94541730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21636#discussion_r94546722
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
> @@ -9,23 +9,30 @@
> [...]
> +    sha256 = "e707bcbdf6d17244bc104753274f33044a4140a8aaac91016cf4a2f9d1f4e5bf";
>    };
>  
> +  # Unclear what it wants, but doesn't work.
>    doCheck = false;
> +  checkPhase = ''
> +    py.test
> +  '';

It seems a significant part of the test suite is not included
https://github.com/Flexget/Flexget/tree/develop/flexget/tests
You might want to fetch from GitHub instead of PyPI.
