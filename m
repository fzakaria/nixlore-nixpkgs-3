From: "surajbarkale" <surajbarkale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS CLI version 2
Date: Thu, 21 May 2020 00:44:11 +0000
Message-ID: <80956.c631811995@nixpkgs.nixlore.dev>
In-Reply-To: <80956@nixpkgs.nixlore.dev>
References: <80956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80956#issuecomment-631811995
X-GitHub-Login: surajbarkale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The overlay proposed by @dhess worked for me on macOS as well. I bumped up the version to following:
```
      botocore = super.botocore.overridePythonAttrs (oldAttrs: rec {
        version = "2.0.0dev19";
        src = fetchFromGitHub {
          owner = "boto";
          repo = "botocore";
          rev = "ce7b76d296b345d7647f50557606947ad857a786";
          sha256 = "0g9pvcs94v2znjkzzjnz30021q9bm97fxmlhxvql6im3c6adrqb3";
        };
      });
-----
  pname = "awscli";
  version = "2.0.15";

  src = fetchFromGitHub {
    owner = "aws";
    repo = "aws-cli";
    rev = version;
    sha256 = "030pw7aa1y13awrpwlsq3ib633fh1z4rzkz8b31x7jg7s1hxrsvr";
  };
```
