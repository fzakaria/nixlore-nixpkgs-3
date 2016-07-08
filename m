From: "cheecheeo" <cheecheeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Autojump fails "undefined symbol: _PyCodecInfo_GetIncrementalEncoder"
Date: Fri, 08 Jul 2016 18:41:31 +0000
Message-ID: <16790.c231440227@nixpkgs.nixlore.dev>
In-Reply-To: <16790@nixpkgs.nixlore.dev>
References: <16790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16790#issuecomment-231440227
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Like this?
```
% sh
sh-4.3$ env -i
sh-4.3$ nix-store -r /nix/store/dr4sm5yc6wxddbdwvy59439p51fqyb4g-autojump-22.2.4
warning: you did not specify ‘--add-root’; the result might be removed by the garbage collector
/nix/store/dr4sm5yc6wxddbdwvy59439p51fqyb4g-autojump-22.2.4
sh-4.3$ /nix/store/dr4sm5yc6wxddbdwvy59439p51fqyb4g-autojump-22.2.4/bin/autojump --help
Traceback (most recent call last):
  File "/nix/store/dr4sm5yc6wxddbdwvy59439p51fqyb4g-autojump-22.2.4/bin/autojump", line 43, in <module>
    from autojump_data import dictify
  File "/nix/store/dr4sm5yc6wxddbdwvy59439p51fqyb4g-autojump-22.2.4/bin/autojump_data.py", line 10, in <module>
    from tempfile import NamedTemporaryFile
  File "/nix/store/crvgrgvya6ggj67qknbs6aq7lp03n9v1-python-2.7.11/lib/python2.7/tempfile.py", line 32, in <module>
    import io as _io
  File "/nix/store/crvgrgvya6ggj67qknbs6aq7lp03n9v1-python-2.7.11/lib/python2.7/io.py", line 51, in <module>
    import _io
ImportError: /nix/store/crvgrgvya6ggj67qknbs6aq7lp03n9v1-python-2.7.11/lib/python2.7/lib-dynload/_io.so: undefined symbol: _PyCodecInfo_GetIncrementalEncoder
```
