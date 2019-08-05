From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.paste: 3.0.8 -> 3.1.0
Date: Mon, 05 Aug 2019 19:26:03 +0000
Message-ID: <66097.r270960074@nixpkgs.nixlore.dev>
In-Reply-To: <66097@nixpkgs.nixlore.dev>
References: <66097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66097#pullrequestreview-270960074
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

odd behavior master vs this udpate

master
```
$ ./result/bin/gnomecast --help
org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.ScreenSaver was not provided by any .service files
org.freedesktop.DBus.Error.ServiceUnknown: The name org.mate.ScreenSaver was not provided by any .service files
ERROR: got an unexpected keyword argument 'help'
python gnomecast.py [<media_filename>] [-d|--device <chromecast_name>] [-s|--subtitles <subtitles_filename>]
```
PR:
```
[nix-shell:~/.cache/nix-review/pr-66097]$ ./results/gnomecast/bin/gnomecast --help
Fatal Python error: initsite: Failed to import the site module
Traceback (most recent call last):
  File "/nix/store/lqxjmvrcxinr0lsj0gklqri8h9p3i4y8-python2.7-setuptools-41.0.1/lib/python2.7/site-packages/site.py", line 73, in <module>
    __boot()
  File "/nix/store/lqxjmvrcxinr0lsj0gklqri8h9p3i4y8-python2.7-setuptools-41.0.1/lib/python2.7/site-packages/site.py", line 26, in __boot
    import imp  # Avoid import loop in Python 3
  File "/nix/store/w7gsq8v86hni4ynaqgwwlnlny115ylng-python3-3.7.4/lib/python3.7/imp.py", line 27, in <module>
    import tokenize
  File "/nix/store/w7gsq8v86hni4ynaqgwwlnlny115ylng-python3-3.7.4/lib/python3.7/tokenize.py", line 33, in <module>
    import re
  File "/nix/store/w7gsq8v86hni4ynaqgwwlnlny115ylng-python3-3.7.4/lib/python3.7/re.py", line 143, in <module>
    class RegexFlag(enum.IntFlag):
AttributeError: module 'enum' has no attribute 'IntFlag'
```
