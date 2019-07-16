From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] [WIP] Update Azure sdk
Date: Tue, 16 Jul 2019 19:36:08 +0000
Message-ID: <63612.c511955676@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612#issuecomment-511955676
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit eventually yes

@FRidh AFAIK, upstream is waiting for python2 to be phased out and then they can remove their `azure-nspkg` "work-around"

for the buildHelpers, I was thinking I can do something to the effect of a pass thru function which would default the postInstall and postPatch phases similar to:

pkgs/top-level/python-packages.nix
```
  buildAzurePythonPackage =
    let
      # remove python2 vs python3 namespace hacks
      postPatch' = ''
        sed '/azure-namespace-package/d' setup.py
        rm -f azure_bdist_wheel.py
      '';
      postInstall' = (if isPy3k then ''
        rm -f "$out/lib/${python.sitePackages}"/azure/__init__.py
      '' else ''
        echo "__import__('pkg_resources').declare_namespace(__name__)" > "$out/lib/${python.sitePackages}"/azure/__init__.py
      '');
    in
      { postPatch ? postPatch'
      , postInstall ? postInstall', ...}@attrs:
        buildPythonPackage attrs;
```

then a package would look like:
```
{ buildAzurePythonPackage
, fetchPypi
, isPy3k
, lib
, python
, azure-common
, msrestazure
}:

buildAzurePythonPackage rec {
  version = "4.1.3"; # don't bump version until next bump of azure umbrella package
  pname = "azure-batch";

  src = fetchPypi {
    inherit pname version;
    extension = "zip";
    sha256 = "0k1n73qpa2ns2kjsf9rjsv4b0vcdw6dggfr5c95igaxynpmwfwfd";
  };

  propagatedBuildInputs = [
    azure-common
    msrestazure
  ];

  # tests not included in source package
  # github repo contains over 80 other azure namespace packages
  doCheck = false;

  meta = with lib; {
    description = "Microsoft Azure SDK for Python";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = licenses.mit;
    maintainers = with maintainers; [ jonringer ];
  };
}
```

instead of the previous
```
{ buildPythonPackage
, fetchPypi
, isPy3k
, lib
, python
, azure-common
, msrestazure
}:

buildPythonPackage rec {
  version = "4.1.3"; # don't bump version until next bump of azure umbrella package
  pname = "azure-batch";

  src = fetchPypi {
    inherit pname version;
    extension = "zip";
    sha256 = "0k1n73qpa2ns2kjsf9rjsv4b0vcdw6dggfr5c95igaxynpmwfwfd";
  };

  propagatedBuildInputs = [
    azure-common
    msrestazure
  ];

  # Prevent package from doing unusual wheel build from source
  postPatch = ''
    substituteInPlace setup.cfg \
      --replace "azure-namespace-package = azure-nspkg" ""
    rm azure_bdist_wheel.py
  '';

  # Ahere to PEP420 for python3
  postInstall = lib.optionalString isPy3k ''
    rm "$out/lib/${python.libPrefix}"/site-packages/azure/__init__.py
  '';

  # tests not included in source package
  # github repo contains over 80 other azure namespace packages
  doCheck = false;

  meta = with lib; {
    description = "Microsoft Azure SDK for Python";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = licenses.mit;
    maintainers = with maintainers; [ jonringer ];
  };
}
```
           
across 80 or so packages, this will help a lot :)
