From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Packages for the python coreapi client
Date: Mon, 12 Aug 2019 19:58:04 +0000
Message-ID: <66391.c520572012@nixpkgs.nixlore.dev>
In-Reply-To: <66391@nixpkgs.nixlore.dev>
References: <66391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66391#issuecomment-520572012
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a problem that I added an additional package that depends on the ones in the PR?

I followed the same conventions as the previous ones. The new package is `drf-yasg` which generates API documentation from `django-rest-framework` schemas. 

I tried to fetch the source from GitHub to run the tests, but I couldn't get past the modules attempting to access the `django.conf.settings` module. In case anyone wants to try. I had to do a little hack to get the GitHub build to work on python3x.

```
{
  stdenv,
  buildPythonPackage,
  fetchFromGitHub,
  inflection,
  ruamel_yaml,
  setuptools_scm,
  six,
  coreapi,
  djangorestframework,
  pytest,
  datadiff,
}:

buildPythonPackage rec {
  pname = "drf-yasg";
  version = "1.16.1";

  # setuptools_scm error on python3x
  # https://github.com/python-cmd2/cmd2/pull/681#issuecomment-493833472
  SETUPTOOLS_SCM_PRETEND_VERSION="0.9.13";

  src = fetchFromGitHub {
    repo = pname;
    owner = "axnsan12";
    rev = version;
    sha256 = "1kn1ys9d6lsyh5c2bmrdf0hx7gqm2ds61zipvkc3j4jxzdvb668b";
  };

  propagatedBuildInputs = [
    six
    inflection
    ruamel_yaml
    setuptools_scm
    coreapi
    djangorestframework
  ];

  checkInputs = [ pytest datadiff ];
  checkPhase = ''
    pytest tests
  '';

  meta = with stdenv.lib; {
    description = "Generation of Swagger/OpenAPI schemas for Django REST Framework";
    homepage = https://github.com/axnsan12/drf-yasg;
    maintainers = with maintainers; [ ivegotasthma ];
    license = licenses.bsd3;
  };
}
```
