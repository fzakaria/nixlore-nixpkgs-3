From: "yegle" <yegle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyter Notebook has no kernels with Python 2
Date: Mon, 04 Dec 2017 08:34:10 +0000
Message-ID: <23855.c348893758@nixpkgs.nixlore.dev>
In-Reply-To: <23855@nixpkgs.nixlore.dev>
References: <23855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23855#issuecomment-348893758
X-GitHub-Login: yegle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still able to reliably reproduce this issue with the following `default.nix` file. If I remove `matplotlib` then everything would be fine.

I wonder if this is really fixed?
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
    python27Packages.ipython
    python27Packages.notebook
    python27Packages.pandas
    python27Packages.matplotlib
    spark_no_mesos
  ];
  shellHook = ''
    export PYSPARK_DRIVER_PYTHON=$(which jupyter-notebook)
  '';
}
```
```
$ nix-shell
[nix-shell:~]$ ipython
Traceback (most recent call last):
  File "/nix/store/dsxxakcw9yzgb37c8k1nb0c8hmwhv0q1-python2.7-ipython-5.3.0/bin/.ipython-wrapped", line 8, in <module>
    from IPython import start_ipython
  File "/nix/store/dsxxakcw9yzgb37c8k1nb0c8hmwhv0q1-python2.7-ipython-5.3.0/lib/python2.7/site-packages/IPython/__init__.py", line 48, in <module>
    from .core.application import Application
  File "/nix/store/dsxxakcw9yzgb37c8k1nb0c8hmwhv0q1-python2.7-ipython-5.3.0/lib/python2.7/site-packages/IPython/core/application.py", line 25, in <module>
    from IPython.core import release, crashhandler
  File "/nix/store/dsxxakcw9yzgb37c8k1nb0c8hmwhv0q1-python2.7-ipython-5.3.0/lib/python2.7/site-packages/IPython/core/crashhandler.py", line 28, in <module>
    from IPython.core import ultratb
  File "/nix/store/dsxxakcw9yzgb37c8k1nb0c8hmwhv0q1-python2.7-ipython-5.3.0/lib/python2.7/site-packages/IPython/core/ultratb.py", line 128, in <module>
    from IPython.utils.terminal import get_terminal_size
  File "/nix/store/dsxxakcw9yzgb37c8k1nb0c8hmwhv0q1-python2.7-ipython-5.3.0/lib/python2.7/site-packages/IPython/utils/terminal.py", line 22, in <module>
    from backports.shutil_get_terminal_size import get_terminal_size as _get_terminal_size
ImportError: No module named shutil_get_terminal_size
```
