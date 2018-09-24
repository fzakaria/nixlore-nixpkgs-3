From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.elasticsearch-dsl: 0.0.9 -> 6.2.1
Date: Mon, 24 Sep 2018 17:57:06 +0000
Message-ID: <47283.rc219931103@nixpkgs.nixlore.dev>
In-Reply-To: <47283.patch.18c7fbd78d9f@nixpkgs.nixlore.dev>
References: <47283@nixpkgs.nixlore.dev> <47283.patch.18c7fbd78d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47283#discussion_r219931103
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2197,27 +2197,9 @@ in {
> [...]
> -      homepage = https://github.com/elasticsearch/elasticsearch-dsl-py;
> -      license = licenses.asl20;
> -      maintainers = with maintainers; [ desiderius ];
> -    };
> -  });
> +  elasticsearch-dsl = callPackage ../development/python-modules/elasticsearch-dsl { };
> +  # alias
> +  elasticsearchdsl = callPackage ../development/python-modules/elasticsearch-dsl { };

this will evaluate the same module twice, better use: `elasticsearchdsl = elasticsearch-dsl`.
