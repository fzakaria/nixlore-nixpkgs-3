From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.opentracing: init at 2.2.0
Date: Sat, 31 Aug 2019 07:26:09 +0000
Message-ID: <67760.c526808249@nixpkgs.nixlore.dev>
In-Reply-To: <67760@nixpkgs.nixlore.dev>
References: <67760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67760#issuecomment-526808249
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> { lib, buildPythonPackage, fetchPypi, isPy27
> , futures
> , gevent
> , mock
> , pytest
> , tornado
> }:
> 
> buildPythonPackage rec {
>   pname = "opentracing";
>   version = "2.2.0";
> 
>   src = fetchPypi {
>     inherit pname version;
>     sha256 = "cfd231ba5c58f90bc277787e62861eb0c6e4af76e42957bec240bbdf71fb7e0e";
>   };
> 
>   propagatedBuildInputs = lib.optional isPy27 futures;
> 
>   checkInputs = [ gevent mock pytest tornado ];
>   checkPhase = ''
>     pytest
>   '';
> 
>   meta = with lib; {
>     description = "This library is a Python platform API for OpenTracing";
>     homepage = "https://github.com/opentracing/opentracing-python";
>     license = licenses.asl20;
>     maintainers = with maintainers; [ rakesh4g ];
>   };
> }

Thanks @jonringer. Yes it looks more appropriate. I will test this in my environment and update.
