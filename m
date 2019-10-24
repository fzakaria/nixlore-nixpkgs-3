From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapproxy: init at 1.12.0
Date: Thu, 24 Oct 2019 11:54:42 +0000
Message-ID: <68628.rc338529962@nixpkgs.nixlore.dev>
In-Reply-To: <68628.rc338523207@nixpkgs.nixlore.dev>
References: <68628@nixpkgs.nixlore.dev> <68628.rc338523207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68628#discussion_r338529962
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mapproxy/default.nix b/pkgs/applications/misc/mapproxy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    pyyaml
> +    python3Packages.pyproj
> +    shapely
> +    gdal
> +    lxml
> +  ];
> +
> +  doCheck = false;

Hi @FRidh ,
As mentioned above https://github.com/NixOS/nixpkgs/pull/68628#issuecomment-531134364

The test cases are disabled because 
Dependency list is huge.
https://github.com/mapproxy/mapproxy/blob/master/requirements-tests.txt
There are security issues with package Riak
https://github.com/NixOS/nixpkgs/issues/33876
https://github.com/NixOS/nixpkgs/pull/56480
