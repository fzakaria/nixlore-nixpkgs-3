From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.colorgram: init at 1.2.0
Date: Thu, 19 Dec 2019 01:26:25 +0000
Message-ID: <75896.rc359648948@nixpkgs.nixlore.dev>
In-Reply-To: <75896.patch.368196ccebe5@nixpkgs.nixlore.dev>
References: <75896@nixpkgs.nixlore.dev> <75896.patch.368196ccebe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75896#discussion_r359648948
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colorgram/default.nix b/pkgs/development/python-modules/colorgram/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname;
> +    inherit version;
> +    sha256 = "e77766a5f9de7207bdef8f1c22a702cbf09630eae3bc46a450b9d9f12a7bfdbf";
> +  };
> +
> +  propagatedBuildInputs = [ pillow ];
> +

please add tests, you may need to check out from git hub

```
writing colorgram.py.egg-info/PKG-INFO
writing dependency_links to colorgram.py.egg-info/dependency_links.txt
writing requirements to colorgram.py.egg-info/requires.txt
writing top-level names to colorgram.py.egg-info/top_level.txt
reading manifest file 'colorgram.py.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'colorgram.py.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s
````

tests will ensure that your package isn't broken by version bumps
