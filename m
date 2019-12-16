From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lice: exception on startup
Date: Mon, 16 Dec 2019 11:04:59 +0000
Message-ID: <75521.c566013855@nixpkgs.nixlore.dev>
In-Reply-To: <75521@nixpkgs.nixlore.dev>
References: <75521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75521#issuecomment-566013855
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Give this a try

```
{ stdenv, python3Packages }:

python3Packages.buildPythonPackage rec {

  pname = "lice";
  version = "0.6";

  src = python3Packages.fetchPypi {
    inherit pname version;
    sha256 = "0skyyirbidknfdzdvsjga8zb4ar6xpd5ilvz11dfm2a9yxh3d59d";
  };

  propagatedBuildInputs = [
    python3Packages.setuptools
  ];

  checkInputs = [
    python3Packages.pytest
  ];

  checkPhase = "pytest";

  meta = with stdenv.lib; {
    description = "Print license based on selection and user options.";
    homepage = https://github.com/licenses/lice;
    license = licenses.bsd3;
    maintainers = with maintainers; [ swflint ];
    platforms = platforms.unix;
  };

}
```
