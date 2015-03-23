From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildPythonPackage` does not seem to propagate inputs passed via directory
Date: Mon, 23 Mar 2015 19:51:37 +0000
Message-ID: <6955.c85166970@nixpkgs.nixlore.dev>
In-Reply-To: <6955@nixpkgs.nixlore.dev>
References: <6955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6955#issuecomment-85166970
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so I'm increasingly thinking this is all stemming from my ignorance of what `buildPythonPackage` actually does. I created a faux-pandas package by jury-rigging the expression for `pandas` in `python-packages.nix`. I made an empty folder and dropped this `default.nix` in there:
``` nix
with import <nixpkgs> {};

let modules = python26.modules; in

buildPythonPackage rec {
  name = "pandas-0.15.0";

  src = pkgs.fetchurl {
    url = "https://pypi.python.org/packages/source/p/pandas/${name}.tar.gz";
    sha256 = "1w3wjnn3v37hf3hrd24lfgk6vpykarv9mihhpcfq6y7rg586bgjk";
  };

  buildInputs = with pkgs.python27Packages; [ nose ];
  propagatedBuildInputs = with pkgs.python27Packages; [ dateutil numpy pytz modules.sqlite3 ];

  # Tests require networking to pass
  doCheck = false;

  meta = {
    homepage = "http://pandas.pydata.org/";
    description = "Python Data Analysis Library";
    license = stdenv.lib.licenses.bsd3;
    maintainers = [ stdenv.lib.maintainers.raskin ];
    platforms = stdenv.lib.platforms.linux;
  };
}
```
And a similar, though different, thing occurs. Now, when I run `nix-build`, I get a `result` folder which contains what I'd expect:
```
pandas-test> ls result/lib/python2.7/site-packages
pandas  pandas-0.15.0-py2.7.egg-info  python2.7-pandas-0.15.0-nix-python-propagated-native-build-inputs.pth
pandas-test> cat result/lib/python2.7/site-packages/python2.7-pandas-0.15.0-nix-python-propagated-native-build-inputs.pth 
/nix/store/qqga4klc1pz4gnr2js1fw8714br601g8-python2.7-dateutil-2.2/lib/python2.7/site-packages
/nix/store/zq7p7shxc90vnd1fs105xp3kyc87n6fn-python2.7-numpy-1.8.2/lib/python2.7/site-packages
/nix/store/v7f224cq34m9ff5a705wvbw0kgjm16sl-python2.7-pytz-2013.9/lib/python2.7/site-packages
/nix/store/mi3k70qyq1qd3cp913vnbwz7f5wbkg9a-python-2.7.9/lib/python2.7/site-packages
```
OK, so great right? Except:
```
pandas-test> nix-shell --pure

[nix-shell:~/workspace/nix/pandas-test]$ python
Python 2.7.9 (default, Jan 01 1970, 00:00:01) 
[GCC 4.8.4] on linux2
Type "help", "copyright", "credits" or "license" for more information.
>>> import pandas
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ImportError: No module named pandas
>>> 
```
Huh? Now I can't even import `pandas` when I've activated the shell! What's going on here? What exactly does `buildPythonPackage` do, and what's the difference between `nix-build` and `nix-shell`? Why in my earlier `foo` example did the path to `foo` get added to my `$PYTHONPATH`, while that _didn't_ happen with `pandas`?
