From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python.pkgs.pytest-mock bulid fails
Date: Tue, 02 Jul 2019 01:02:00 +0000
Message-ID: <63826.c507477761@nixpkgs.nixlore.dev>
In-Reply-To: <63826@nixpkgs.nixlore.dev>
References: <63826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63826#issuecomment-507477761
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this from my overlay solves it (but still waiting for a release):

```
        pytest-mock = pythonsuper.pytest-mock.overrideAttrs(oa: {
          src = super.fetchFromGitHub {
            rev = "189cc599d3bfbe91a17c93211c04237b6c5849b1";
            owner = "pytest-dev";
            repo = "pytest-mock";
            sha256 = "1p33zz11kk5qfwyaqgzwil5p555n29qrcb770rn3pa7cy8ncnxqk";
          };
          SETUPTOOLS_SCM_PRETEND_VERSION="1.10.5";
        });

```
