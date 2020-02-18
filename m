From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OSMPythonTools: init at 0.2.6
Date: Tue, 18 Feb 2020 17:04:22 +0000
Message-ID: <80444.rc380809366@nixpkgs.nixlore.dev>
In-Reply-To: <80444.rc380785040@nixpkgs.nixlore.dev>
References: <80444@nixpkgs.nixlore.dev> <80444.rc380785040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80444#discussion_r380809366
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -937,6 +937,8 @@ in {
>  
>    osmnx = callPackage ../development/python-modules/osmnx { };
>  
> +  OSMPythonTools = callPackage ../development/python-modules/OSMPythonTools { };

I'm a bit confused by you mentioning "module names" and PEP 8. My understanding is the following. (Please excuse that I'm stating some probably already obvious stuff while trying to sort this out.)

These names are involved here (and with upstream and this PR as-is all set to `OSMPythonTools`):
- the Python module name (what is used in `import` statements)
- the PyPI package name (what is used by `fetchPypi` or would be used when installing with `pip` or compatible tools from the Python ecosystem)
- the NixPkgs derivation name less the version (`pname`)
- the NixPkgs attribute name within `python3Packages`

As PEP 8 is for Python code and the Python ecosystem, its [naming conventions](https://pep8.org/#naming-conventions) per-se apply only to the first two and [would indeed mandate a lowercase name](https://pep8.org/#package-and-module-names). I don't think we should change the first two in NixPkgs. (In the case of the python module, that would cause incompatibilities with Python scripts importing that module using its upstream name. The PyPI package name doesn't seem to be case sensitive, though.) So if those were to change, that'd be the task of upstream and would mean a breaking change there.

For the latter two, while I see no reason why PEP 8 should apply to them (those are are a Nix identifier and a Nix value, respectively, not Python names), I'm not opposed to use all-lowercase names. I've initially chosen to use the same name as the PyPI package and Python module, because
- that seems to be what the library is known as
- containing an abbreviation, the name is hard to make sense of without any indication where words begin and end

Interestingly, the [GitHub repo's](https://github.com/mocnik-science/osm-python-tools) name is `osm-python-tools`.

Please advise whether:
- NixPkgs derivation name less the version (`pname`) should be changed
- NixPkgs attribute name within `python3Packages` should be changed

... and whether to `osmpythontools` or to some other value.
