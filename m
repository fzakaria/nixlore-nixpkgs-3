From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.setuptools: Remove windows files and make reproducible
Date: Tue, 22 Oct 2019 18:34:52 +0000
Message-ID: <71101.c545095976@nixpkgs.nixlore.dev>
In-Reply-To: <71101@nixpkgs.nixlore.dev>
References: <71101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71101#issuecomment-545095976
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

90be4c2 broke the `python2.pkgs.twisted` package. Reverting it fixes the build. Here's the error:
```
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/build/Twisted-18.9.0/dist /build/Twisted-18.9.0
DEPRECATION: Python 2.7 will reach the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 won't be maintained after that date. A future version of pip will drop support for Python 2.7. More details about Python >
Processing ./Twisted-18.9.0-cp27-cp27mu-linux_x86_64.whl
Requirement already satisfied: Automat>=0.3.0 in /nix/store/11m5qcsi7wrxn910frk7330m5v9iwz1q-python2.7-Automat-0.7.0/lib/python2.7/site-packages (from Twisted==18.9.0) (0.7.0)
Requirement already satisfied: incremental>=16.10.1 in /nix/store/3v8r3c2yxgw6hhr095sjpn6ni7aivihf-python2.7-incremental-17.5.0/lib/python2.7/site-packages (from Twisted==18.9.0) (17.5.0)
Requirement already satisfied: zope.interface>=4.4.2 in /nix/store/ckj1nf5v6r76da62p73dlrgzi9azaj64-python2.7-zope.interface-4.6.0/lib/python2.7/site-packages (from Twisted==18.9.0) (4.6.0)
Requirement already satisfied: attrs>=17.4.0 in /nix/store/gi5sddwicyv1z4nplpxkdxdyz0a8vr9m-python2.7-attrs-18.2.0/lib/python2.7/site-packages (from Twisted==18.9.0) (18.2.0)
Requirement already satisfied: hyperlink>=17.1.1 in /nix/store/1px2m054rrsn4hf11js1hrr20d2ac4aq-python2.7-hyperlink-18.0.0/lib/python2.7/site-packages (from Twisted==18.9.0) (18.0.0)
Requirement already satisfied: PyHamcrest>=1.9.0 in /nix/store/i1jdq72z5gs36w70slwc955z68cigdyf-python2.7-PyHamcrest-1.9.0/lib/python2.7/site-packages (from Twisted==18.9.0) (1.9.0)
Requirement already satisfied: constantly>=15.1 in /nix/store/fmn41vl2khs9l9fi2bngyxlga3i4vdaj-python2.7-constantly-15.1.0/lib/python2.7/site-packages (from Twisted==18.9.0) (15.1.0)
Requirement already satisfied: six in /nix/store/c2xxvfvnbg8z6pqnjx34mdhkrvzsdpbf-python2.7-six-1.12.0/lib/python2.7/site-packages (from Automat>=0.3.0->Twisted==18.9.0) (1.12.0)
Requirement already satisfied: setuptools in /nix/store/m3s2hmgrdnqgizjffbg5bjsxkj7jyhzp-python2.7-setuptools-41.2.0/lib/python2.7/site-packages (from zope.interface>=4.4.2->Twisted==18.9.0) (41.2.0)
Requirement already satisfied: idna>=2.5 in /nix/store/4zjn9dq1jhb7zk7ilrpj76fjinj5jy4a-python2.7-idna-2.8/lib/python2.7/site-packages (from hyperlink>=17.1.1->Twisted==18.9.0) (2.8)
Installing collected packages: Twisted
  WARNING: The scripts cftp, ckeygen, conch, mailmail, pyhtmlizer, tkconch, trial, twist and twistd are installed in '/nix/store/kzf182i4m4jq32qrj6ygfdgj7fky2frx-python2.7-Twisted-18.9.0/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed Twisted-18.9.0
/build/Twisted-18.9.0
Traceback (most recent call last):
  File "/nix/store/kzf182i4m4jq32qrj6ygfdgj7fky2frx-python2.7-Twisted-18.9.0/bin/twistd", line 6, in <module>
    from twisted.scripts.twistd import run
  File "/nix/store/kzf182i4m4jq32qrj6ygfdgj7fky2frx-python2.7-Twisted-18.9.0/lib/python2.7/site-packages/twisted/scripts/twistd.py", line 13, in <module>
    from twisted.application import app
  File "/nix/store/kzf182i4m4jq32qrj6ygfdgj7fky2frx-python2.7-Twisted-18.9.0/lib/python2.7/site-packages/twisted/application/app.py", line 17, in <module>
    from twisted import copyright, plugin, logger
  File "/nix/store/kzf182i4m4jq32qrj6ygfdgj7fky2frx-python2.7-Twisted-18.9.0/lib/python2.7/site-packages/twisted/plugin.py", line 18, in <module>
    from zope.interface import Interface, providedBy
ImportError: No module named zope.interface
```
