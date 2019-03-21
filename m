From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.elasticsearch-curator: pass "click" dependency in version 6.7
Date: Thu, 21 Mar 2019 09:23:59 +0000
Message-ID: <58023.rc267672436@nixpkgs.nixlore.dev>
In-Reply-To: <58023.rc267671639@nixpkgs.nixlore.dev>
References: <58023@nixpkgs.nixlore.dev> <58023.rc267671639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58023#discussion_r267672436
X-GitHub-Login: dotlambda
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

We could use `packageOverrides` if elasticsearch-curator was only an application. However, according to https://github.com/elastic/curator#curator-api-documentation it also has an API.
