From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using pandas-master
Date: Thu, 23 Jan 2020 19:42:26 +0000
Message-ID: <56183.c577842730@nixpkgs.nixlore.dev>
In-Reply-To: <56183@nixpkgs.nixlore.dev>
References: <56183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56183#issuecomment-577842730
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For sake of completeness here is a fix (note the SETUPTOOLS_SCM_PRETEND_VERSION)

```
    pandas = python3Packages.pandas.overridePythonAttrs (oa: {
      src = fetchFromGitHub {
        owner = "pandas-dev";
        repo = "pandas";
        rev = "7ab9ff579daebd6b16c357221850f85c7e218d97";
        sha256 = "2hhlWXljxTY5EdGOGJDUYXSw9FHJsXj/qZIApygXDcE=";
      };
      # to prevent "ZIP does not support timestamps before 1980"
      SOURCE_DATE_EPOCH=315532800;
      SETUPTOOLS_SCM_PRETEND_VERSION="0.26.0";
      doCheck = false;
      installCheckPhase = false;
    });
```
