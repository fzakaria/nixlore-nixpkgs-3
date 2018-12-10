From: "domo141" <domo141@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Notmuch fails to build on master
Date: Mon, 10 Dec 2018 14:00:31 +0000
Message-ID: <51822.c445824668@nixpkgs.nixlore.dev>
In-Reply-To: <51822@nixpkgs.nixlore.dev>
References: <51822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51822#issuecomment-445824668
X-GitHub-Login: domo141
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case of notmuch tests, it is possible that some of the PYTHON* environment variables
we set confuses gdb which python extension is using python 2.7.

(or then not, the log below ( https://hydra.nixos.org/build/85712357/nixlog/1 ) shows mixup of python 2.7 and 3.7 ...)
```
    +Fatal Python error: initsite: Failed to import the site module
        +Traceback (most recent call last):
        +  File "/nix/store/wvfm7149wwdmgyhcyfq9zmxiy9wbq7zb-python2.7-setuptools-40.4.3/lib/python2.7/site-packages/site.py", line 73, in <module>
        +    __boot()
        +  File "/nix/store/wvfm7149wwdmgyhcyfq9zmxiy9wbq7zb-python2.7-setuptools-40.4.3/lib/python2.7/site-packages/site.py", line 26, in __boot
        +    import imp  # Avoid import loop in Python 3
        +  File "/nix/store/yxiqcxi4ml1k7v7yxsfcwarji2w551bc-python3-3.7.1/lib/python3.7/imp.py", line 27, in <module>
        +    import tokenize
        +  File "/nix/store/yxiqcxi4ml1k7v7yxsfcwarji2w551bc-python3-3.7.1/lib/python3.7/tokenize.py", line 33, in <module>
        +    import re
        +  File "/nix/store/yxiqcxi4ml1k7v7yxsfcwarji2w551bc-python3-3.7.1/lib/python3.7/re.py", line 143, in <module>
        +    class RegexFlag(enum.IntFlag):
        +AttributeError: module 'enum' has no attribute 'IntFlag'
```
