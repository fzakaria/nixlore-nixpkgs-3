From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyterlab 1.0.4 fails to build, citing missing `tornado` version which exists
Date: Mon, 05 Aug 2019 02:07:48 +0000
Message-ID: <65625.c518060323@nixpkgs.nixlore.dev>
In-Reply-To: <65625@nixpkgs.nixlore.dev>
References: <65625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65625#issuecomment-518060323
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl, Great, it looks like I'm getting closer. I now have:
```
with import <nixpkgs> {};

(let
    my_jupyterlab = python37.pkgs.buildPythonPackage rec {
      pname = "jupyterlab";
      version = "1.0.4";

      src = python37.pkgs.fetchPypi {
        inherit pname version;
        sha256 = "0vhdbzrphirl3x37d4zh0gaxhs6f7wj0i30wy4878yjkmlr219rj";
      };

      propagatedBuildInputs = with python37.pkgs; [ notebook ];
      doCheck = false;
    };
    my_jupyterlab_server = python37.pkgs.buildPythonPackage rec {
      pname = "jupyterlab_server";
      version = "1.0.0";
      src = python37.pkgs.fetchPypi {
        inherit pname version;
        sha256 = "06hsyk0nrikcmqgv3l29bhgdmvdls1d9bfdwnl1pvxwkizp66zm7";
      };
      propagatedBuildInputs = with python37.pkgs; [ notebook jsonschema ];
    };

  in python37.withPackages (ps: [ps.jupyter ps.tornado my_jupyterlab_server my_jupyterlab])
).env

```
Although now it complains that it doesn't have a `json5` package, but I can't find that in nixpkgs. Any ideas about how to proceed from here?
