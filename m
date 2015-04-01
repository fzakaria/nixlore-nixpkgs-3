From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 2.7.9 urlopen error [SSL: CERTIFICATE_VERIFY_FAILED]
Date: Wed, 01 Apr 2015 16:34:46 +0000
Message-ID: <7124.c88547237@nixpkgs.nixlore.dev>
In-Reply-To: <7124@nixpkgs.nixlore.dev>
References: <7124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7124#issuecomment-88547237
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I'm sorry for not having a minimal case for this.

I have the following expression installed into my env to provide `fullrelease` cmd from `zest.releaser`, and I get the error when I try to publish a package to pypi. This used to work and I'm not sure what has changed. I had to fallback to system python based virtualenv to get work done :(
```
with import <nixpkgs> { };

let dependencies = rec {
  zest_releaser = buildPythonPackage {
    name = "zest.releaser-3.52";
    src = fetchurl {
      url = "https://pypi.python.org/packages/source/z/zest.releaser/zest.releaser-3.52.zip";
      md5 = "8740e9cc58d794135cc540d7b168f24e";
    };
  };
  zest_pocompile = buildPythonPackage {
    name = "zest.pocompile-1.4";
    src = fetchurl {
      url = "https://pypi.python.org/packages/source/z/zest.pocompile/zest.pocompile-1.4.zip";
      md5 = "a40b0384d2f5dceb374170d7afc8e559";
    };
    propagatedBuildInputs = [
      python27Packages."python-gettext-1.2"
    ];
  };
  gocept_zestreleaser_customupload = buildPythonPackage {
    name = "gocept.zestreleaser.customupload-1.4";
    src = fetchurl {
      url = "https://pypi.python.org/packages/source/g/gocept.zestreleaser.customupload/gocept.zestreleaser.customupload-1.4.zip";
      md5 = "13383cb434c4f4a4c4e77db2b2d8df8a";
    };
    propagatedBuildInputs = [
      zest_releaser
    ];
  };
};

in with dependencies; buildPythonPackage {
  name = "zest.releaser-3.52";
  src = fetchurl {
    url = "https://pypi.python.org/packages/source/z/zest.releaser/zest.releaser-3.52.zip";
    md5 = "8740e9cc58d794135cc540d7b168f24e";
  };
  propagatedBuildInputs = [
    zest_pocompile
    gocept_zestreleaser_customupload
  ];
}
```
