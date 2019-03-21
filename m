From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.elasticsearch-curator: pass "click" dependency in version 6.7
Date: Thu, 21 Mar 2019 10:02:29 +0000
Message-ID: <58023.rc267686115@nixpkgs.nixlore.dev>
In-Reply-To: <58023.rc267671639@nixpkgs.nixlore.dev>
References: <58023@nixpkgs.nixlore.dev> <58023.rc267671639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58023#discussion_r267686115
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1809,7 +1809,9 @@ in {
>    # alias
>    elasticsearchdsl = self.elasticsearch-dsl;
>  
> -  elasticsearch-curator = callPackage ../development/python-modules/elasticsearch-curator { };
> +  elasticsearch-curator = callPackage ../development/python-modules/elasticsearch-curator {
> +    click = callPackage ../development/python-modules/click { version = "6.7"; };

:( That's the end of my python knowledge, tbh. I only use the module, which use elastic-curator as an application: https://github.com/NixOS/nixpkgs/blob/be1c03ddaf867e9a58499cd790d5cd72cffc6fca/nixos/modules/services/search/elasticsearch-curator.nix#L89 .. So I'd be fine with packageOverride or simply wrapping the binary, but I don't know what other usecases for this package that would destroy.
