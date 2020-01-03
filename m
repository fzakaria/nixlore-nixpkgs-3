From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Py3 adb shell
Date: Fri, 03 Jan 2020 17:33:40 +0000
Message-ID: <76260.c570641610@nixpkgs.nixlore.dev>
In-Reply-To: <76260@nixpkgs.nixlore.dev>
References: <76260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76260#issuecomment-570641610
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

firetv needs to be updated because it used the old `pure-python-adb-homeassistant` package name. This is what i meant by a breaking change. You didn't touch the file, but you did affect the way it referred to a dependency. Also, for people that may have been referencing that package, it will no longer exist.

```
{ lib
, buildPythonPackage
, fetchPypi
, adb-homeassistant
, flask
, pure-python-adb-homeassistant
, pycryptodome
, pyyaml
, rsa
}:
buildPythonPackage rec {
  pname = "firetv";
  version = "1.0.9";

  src = fetchPypi {
    inherit pname version;
    sha256 = "602de77411c2caffb322e4ff63fa6cc4eeb9a50c5f4b14e13930ed7cd87cf513";
  };

  propagatedBuildInputs = [
    adb-homeassistant
    flask
    pure-python-adb-homeassistant
    pycryptodome
    pyyaml
    rsa
  ];
...
```
