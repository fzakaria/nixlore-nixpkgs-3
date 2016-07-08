From: "cheecheeo" <cheecheeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Autojump fails "undefined symbol: _PyCodecInfo_GetIncrementalEncoder"
Date: Fri, 08 Jul 2016 19:23:07 +0000
Message-ID: <16790.c231450189@nixpkgs.nixlore.dev>
In-Reply-To: <16790@nixpkgs.nixlore.dev>
References: <16790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16790#issuecomment-231450189
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
% sh
sh-4.3$ env -i
sh-4.3$ /nix/store/crvgrgvya6ggj67qknbs6aq7lp03n9v1-python-2.7.11/bin/python -c "import io"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/crvgrgvya6ggj67qknbs6aq7lp03n9v1-python-2.7.11/lib/python2.7/io.py", line 51, in <module>
    import _io
ImportError: /nix/store/crvgrgvya6ggj67qknbs6aq7lp03n9v1-python-2.7.11/lib/python2.7/lib-dynload/_io.so: undefined symbol: _PyCodecInfo_GetIncrementalEncoder
```
Will update with an strace. Thanks for all the help!

strace:
```
sh-4.3$ /nix/store/crvgrgvya6ggj67qknbs6aq7lp03n9v1-python-2.7.11/bin/python -c "import io" > /tmp/strace.log 2>&1
```
http://lpaste.net/1328265786438975488
