From: "yegle" <yegle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyter Notebook has no kernels with Python 2
Date: Mon, 04 Dec 2017 19:40:58 +0000
Message-ID: <23855.c349081530@nixpkgs.nixlore.dev>
In-Reply-To: <23855@nixpkgs.nixlore.dev>
References: <23855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23855#issuecomment-349081530
X-GitHub-Login: yegle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally figured it out. Thanks @FRidh!

Post here just in case anyone ran into the problem:
```nix
with import <nixpkgs> {};

let
  spark_no_mesos = spark.override { mesosSupport = false; };
in
stdenv.mkDerivation rec {
  name = "pyspark";
  env = buildEnv {
    name = name;
    paths = buildInputs;
  };
  buildInputs = [
    spark_no_mesos

    (python.buildEnv.override {
        ignoreCollisions = true;
        extraLibs = with pythonPackages; [
            ipython
            notebook
            pandas
            matplotlib
        ];
    })
  ];
  shellHook = ''
    export PYSPARK_DRIVER_PYTHON=$(which jupyter-notebook)
  '';
}
```
