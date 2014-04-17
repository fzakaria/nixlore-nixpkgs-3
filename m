From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 2.7 Full: sqlite3 module doesn't work in virtualenv
Date: Thu, 17 Apr 2014 17:13:54 +0000
Message-ID: <492.c40738423@nixpkgs.nixlore.dev>
In-Reply-To: <492@nixpkgs.nixlore.dev>
References: <492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492#issuecomment-40738423
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there's any way around that though. I think the virtualenv needs to be recreated after garbage collection e.g. 

```
$ virtualenv venv
$ ls -l venv/lib/*
total 468
lrwxrwxrwx 1 goibhniu users    81 Apr 17 18:44 _abcoll.py -> /nix/store/jr5gs24iyhmcd9zj3fd3r3i2x293fn4d-python-2.7.6/lib/python2.7/_abcoll.py
-r--r--r-- 1 goibhniu users 28144 Apr 17 18:44 _abcoll.pyc
lrwxrwxrwx 1 goibhniu users    77 Apr 17 18:44 abc.py -> /nix/store/jr5gs24iyhmcd9zj3fd3r3i2x293fn4d-python-2.7.6/lib/python2.7/abc.py
-r--r--r-- 1 goibhniu users  6484 Apr 17 18:44 abc.pyc
lrwxrwxrwx 1 goibhniu users    80 Apr 17 18:44 codecs.py -> /nix/store/jr5gs24iyhmcd9zj3fd3r3i2x293fn4d-python-2.7.6/lib/python2.7/codecs.py
...
```

I think the best we can do here is to make virtualenv provide the same modules provided by the wrapper by default.

EDIT: brevity
