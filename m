From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.opentracing: init at 2.2.0
Date: Fri, 30 Aug 2019 15:17:41 +0000
Message-ID: <67760.r282095728@nixpkgs.nixlore.dev>
In-Reply-To: <67760@nixpkgs.nixlore.dev>
References: <67760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67760#pullrequestreview-282095728
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

need futures for python2, and the tests were meant to be used with pytest. I would do something like:
```
{ lib, buildPythonPackage, fetchPypi, isPy27
, futures
, gevent
, mock
, pytest
, tornado
}:

buildPythonPackage rec {
  pname = "opentracing";
  version = "2.2.0";

  src = fetchPypi {
    inherit pname version;
    sha256 = "cfd231ba5c58f90bc277787e62861eb0c6e4af76e42957bec240bbdf71fb7e0e";
  };

  propagatedBuildInputs = lib.optional isPy27 futures;

  checkInputs = [ gevent mock pytest tornado ];
  checkPhase = ''
    pytest
  '';

  meta = with lib; {
    description = "This library is a Python platform API for OpenTracing";
    homepage = "https://github.com/opentracing/opentracing-python";
    license = licenses.asl20;
    maintainers = with maintainers; [ rakesh4g ];
  };
}
```
