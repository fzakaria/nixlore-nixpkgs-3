From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypi2nix - generating packages from pypi
Date: Mon, 12 Aug 2013 17:52:07 +0000
Message-ID: <815.c22511798@nixpkgs.nixlore.dev>
In-Reply-To: <815@nixpkgs.nixlore.dev>
References: <815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/815#issuecomment-22511798
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Answer to second question:

These are native build inputs. There's no simple way to get these
dependencies, because names are different in different linux distros.
On Aug 12, 2013 7:46 PM, "Bjørn Forsman" notifications@github.com wrote:

> @garbas https://github.com/garbas: This looks really cool! Some
> questions:
> 
> Does it handle specific versions of python modules? I'm guessing yes
> because of this line in your patch:
> 
> propagatedBuildInputs = [ pythonPackages."Distutils2-1.0a4" ];
> 
> I'm guessing that python-packages.json is the hand-written input to
> pypi2nix? If so, why do you have to tell pypi2nix what the buildinputs of
> packages are? Doesn't the pypi database say that?
> -      "lxml": {
> -        "buildInputs": [ "pkgs.libxml2", "pkgs.libxslt" ],
> -        "doCheck": false
> -      },
> 
> Or are you actually _overriding_ pypi dependency information (I see you
> have a "override" section).
> 
> I hope these are not too dumb questions! :-)
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/815#issuecomment-22511290
> .
