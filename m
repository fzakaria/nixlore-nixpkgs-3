From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python virtualenv not working because of sys.prefix mismatch
Date: Sat, 08 Feb 2020 04:17:53 +0000
Message-ID: <66366.c583700965@nixpkgs.nixlore.dev>
In-Reply-To: <66366@nixpkgs.nixlore.dev>
References: <66366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-583700965
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I think you right 


The problem is related to the shell.
Somehow `python -m venv testenv` tries to use `activate.csh` as this file is for csh shell.
In the folder ~/testenv/bin/ I find few files for activision 
```
ls -la ~/testenv/bin/
total 40
drwxr-xr-x    2 mudrii   users         4096 Feb  8 12:12 .
drwxr-xr-x    5 mudrii   users         4096 Feb  8 12:12 ..
-r--r--r--    1 mudrii   users         2206 Feb  8 12:12 activate
-r--r--r--    1 mudrii   users         1258 Feb  8 12:12 activate.csh
-r--r--r--    1 mudrii   users         2410 Feb  8 12:12 activate.fish
-rwxr-xr-x    1 mudrii   users          248 Feb  8 12:12 easy_install
-rwxr-xr-x    1 mudrii   users          248 Feb  8 12:12 easy_install-3.7
-rwxr-xr-x    1 mudrii   users          230 Feb  8 12:12 pip
-rwxr-xr-x    1 mudrii   users          230 Feb  8 12:12 pip3
-rwxr-xr-x    1 mudrii   users          230 Feb  8 12:12 pip3.7
lrwxrwxrwx    1 mudrii   users           40 Feb  8 12:12 python -> /etc/profiles/per-user/mudrii/bin/python
lrwxrwxrwx    1 mudrii   users            6 Feb  8 12:12 python3 -> python
```

Now correct way to activate env is to specify exact source file
For bash > `source /home/mudrii/testenv/bin/activate`
For Fish > `source /home/mudrii/testenv/bin/activate.fish`

**NOTE:**  But the problem still persists with _python3Packages.virtualenv_
