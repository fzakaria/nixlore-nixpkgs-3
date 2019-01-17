From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.cmd2: 0.9.6 -> 0.9.7
Date: Thu, 17 Jan 2019 01:47:23 +0000
Message-ID: <54129.c455011476@nixpkgs.nixlore.dev>
In-Reply-To: <54129@nixpkgs.nixlore.dev>
References: <54129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54129#issuecomment-455011476
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this doesn't seem enough:
```
teto@jedha> nix-shell -p python3Packages.cmd2                                                                                                                                                                                                                  

$ python
Python 3.7.2 (default, Dec 24 2018, 03:41:55) 
[GCC 7.4.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
+>>> import cmd2
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/yb9rrpxycz2mr77ybgizakbwdb7kkd4f-python3.7-cmd2-0.9.7/lib/python3.7/site-packages/cmd2/__init__.py", line 13, in <module>
    from .cmd2 import Cmd, Statement, EmptyStatement, categorize
  File "/nix/store/yb9rrpxycz2mr77ybgizakbwdb7kkd4f-python3.7-cmd2-0.9.7/lib/python3.7/site-packages/cmd2/cmd2.py", line 48, in <module>
    from . import plugin
  File "/nix/store/yb9rrpxycz2mr77ybgizakbwdb7kkd4f-python3.7-cmd2-0.9.7/lib/python3.7/site-packages/cmd2/plugin.py", line 4, in <module>
    import attr
ModuleNotFoundError: No module named 'attr'

```
shall I push an update manually then ?
