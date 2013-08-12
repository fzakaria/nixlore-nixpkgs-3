From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypi2nix - generating packages from pypi
Date: Mon, 12 Aug 2013 19:37:52 +0000
Message-ID: <815.c22519253@nixpkgs.nixlore.dev>
In-Reply-To: <815@nixpkgs.nixlore.dev>
References: <815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/815#issuecomment-22519253
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Bjørn Forsman (2013-08-12 19:45:15)

> @garbas: This looks really cool! Some questions:
> 
> Does it handle specific versions of python modules? I'm guessing yes because of
> this line in your patch:
> 
> propagatedBuildInputs = [ pythonPackages."Distutils2-1.0a4" ];

yes its handling specific version of python packages. later on i will also add
"aliases" which could be used for specific version, eg:

 { name: "example"
   aliases: ['', '1', '1.2']
   }

if there is version 1.2.3 for example package it would produce something like

  self."example" = self."example-1.2.3";
  self."example-1" = self."example-1.2.3";
  self."example-1.2" = self."example-1.2.3";
  self."example-1.2.3" = buildPythonPackage {...};

i'm also not sure of exact 

> I'm guessing that python-packages.json is the hand-written input to pypi2nix?
> If so, why do you have to tell pypi2nix what the buildinputs of packages are?
> Doesn't the pypi database say that?
> -      "lxml": {
> -        "buildInputs": [ "pkgs.libxml2", "pkgs.libxslt" ],
> -        "doCheck": false
> -      },
> 
> Or are you actually overriding pypi dependency information (I see you have a
> "override" section).

as @offlinehacker pointed out, you can not get buildInputs from pypi. thats why
i enable you to extend attribute set which is passed to buildPythonPackage
function. for example if "packageA" has a dependency on "packageB" and
"packageC" and for some reason pypi doesnt list "packageC" as dependency
(happens in some corner cases) then we can still define it in
python-packages.json, eg:

 "packageA": {
   "propagatedBuildInputs": [ "packageC" ]
 }

will be generated to something like:

 self."packageA-1.2.3" = buildPythonPackage {
   ...
   propagatedBuildInputs = [ self."packageB-1.2.3" self."packageC-1.2.3" ];
   ...
 }

> I hope these are not too dumb questions! :-)

no questions are dumb, tnx for taking time to look into it.

## 

Rok Garbas - http://www.garbas.si
