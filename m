From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] flexget: 1.2.337 -> 2.8.17
Date: Fri, 10 Feb 2017 07:27:15 +0000
Message-ID: <21636.rc100483119@nixpkgs.nixlore.dev>
In-Reply-To: <21636.rc94541730@nixpkgs.nixlore.dev>
References: <21636@nixpkgs.nixlore.dev> <21636.rc94541730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21636#discussion_r100483119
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

That is up to you as maintainer. Just remember, if there aren't any tests, those that update dependencies of flexget won't know whether flexget still works. And that happened recently :)
