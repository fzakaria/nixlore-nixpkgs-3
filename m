From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackage.ovirt-engine-sdk: init at 4.3.3
Date: Wed, 15 Jan 2020 17:45:09 +0000
Message-ID: <73389.c574773720@nixpkgs.nixlore.dev>
In-Reply-To: <73389@nixpkgs.nixlore.dev>
References: <73389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73389#issuecomment-574773720
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent some time getting this to work. 2 things stood out to me, why isn't the version just checked in? and they refer to internal modules incorrectly (E.g `from ovirtsdk4 import readers` -> `from .readers import *`)

here's the expression I wrote before I found out upstream is broken:
```
{ lib, buildPythonPackage,fetchFromGitHub
, pycurl
, six
, nose
, libxml2
}:

buildPythonPackage rec {
  pname = "ovirt-engine-sdk-python";
  version = "4.4.0";

  src = fetchFromGitHub {
    owner = "ovirt";
    repo = "ovirt-engine-sdk";
    rev = version;
    sha256 = "059y1wf723gk3gslb684fpsfjw76cx3lm3y71frhan1l8w4p2c88";
  };

  sourceRoot = "source/sdk";

  preBuild = ''
    echo "VERSION = '${version}'" > lib/ovirtsdk4/version.py
  '';

  propagatedBuildInputs = [
    pycurl
    six
    libxml2
  ];

  checkInputs = [ nose ];
  checkPhase = ''
    rm -r lib
    nosetests
  '';

  prePatch = ''
    substituteInPlace setup.py --replace "/usr/include/libxml2" "${lib.getDev libxml2}/include/libxml2"
    substituteInPlace lib/ovirtsdk4/__init__.py --replace "from ovirtsdk4 import readers" "from .reader import *"
  '';

  meta = with lib; {
    homepage = https://github.com/oVirt/ovirt-engine-sdk/;
    description = "The oVirt Python-SDK is a software development kit for the oVirt engine API";
    license = licenses.asl20;
    maintainers = with maintainers; [ cptMikky ];
  };
}
```
