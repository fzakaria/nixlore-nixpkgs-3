From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] breezy: init at 3.0.2
Date: Mon, 24 Feb 2020 07:55:20 +0000
Message-ID: <80808.rc383119004@nixpkgs.nixlore.dev>
In-Reply-To: <80808.patch.ec7b4dd5e846@nixpkgs.nixlore.dev>
References: <80808@nixpkgs.nixlore.dev> <80808.patch.ec7b4dd5e846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80808#discussion_r383119004
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lazr-restfulclient/default.nix b/pkgs/development/python-modules/lazr-restfulclient/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildPythonPackage, fetchPypi, distro, httplib2, oauthlib, setuptools, six, wadllib }:
> +
> +buildPythonPackage rec {
> +  pname = "lazr.restfulclient";
> +  version = "0.14.3";

```suggestion
  version = "0.14.3";
  disabled = isPy27; # namespace is broken for python2
```
python2 namespace is broken, they follow pep420, and python2 is unable to parse it.
```
builder for '/nix/store/xxqjk25awhk4r6g6wh30m7x02g5y82lk-python2.7-lazr.restfulclient-0.14.3.drv' failed with exit code 1; last 10 log lines:
  pythonRemoveBinBytecodePhase
  pythonImportsCheckPhase
  Executing pythonImportsCheckPhase
  Check whether the following modules can be imported: lazr.restfulclient
  Traceback (most recent call last):
    File "<string>", line 1, in <module>
    File "<string>", line 1, in <lambda>
    File "/nix/store/bh447min7f6vqdw3x1iywr1vxyx4ix8y-python-2.7.17/lib/python2.7/importlib/__init__.py", line 37, in import_module
      __import__(name)
  ImportError: No module named lazr.restfulclient
```
