From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python virtualenv not working because of sys.prefix mismatch
Date: Thu, 06 Feb 2020 15:35:18 +0000
Message-ID: <66366.c582962116@nixpkgs.nixlore.dev>
In-Reply-To: <66366@nixpkgs.nixlore.dev>
References: <66366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-582962116
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think the issue is related to `withPackages` or `python3Packages.virtualenv`
I tried both and got the same error.

```
virtualenv my-new-python-venv
Using base prefix '/nix/store/aw85aijllnc5spk2fqbivygrhx6x7411-python3-3.7.6'
New python executable in /home/mudrii/my-new-python-venv/bin/python3.7
Not overwriting existing python script /home/mudrii/my-new-python-venv/bin/python (you must use /home/mudrii/my-new-python-venv/bin/python3.7)
ERROR: The executable /home/mudrii/my-new-python-venv/bin/python3.7 is not functioning
ERROR: It thinks sys.prefix is '/nix/store/aw85aijllnc5spk2fqbivygrhx6x7411-python3-3.7.6' (should be '/home/mudrii/my-new-python-venv')
ERROR: virtualenv is not compatible with this system or executable
```

Trying to replicate @jonringer 
```
> nix-shell -p python3
The program ‘clear’ is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -iA nixos.busybox
  nix-env -iA nixos.ncurses
  nix-env -iA nixos.ncurses5
  nix-env -iA nixos.toybox

>  whereis clear                                                                                                                                                                                      278ms
clear: /nix/store/zzigxi14myf0lvb8k738i2hc1436zxfj-user-environment/bin/clear /nix/store/mvfv6ja85k9mc3ynfmk8yjx1m11x87xz-system-path/bin/clear

> python -m venv testenv
Error: [Errno 13] Permission denied: '/home/mudrii/testenv/bin/activate.csh'

> ls -la /home/mudrii/testenv/bin/activate.csh                                                                                                                                                         
-r--r--r-- 1 mudrii users 1258 Feb  6 23:19 /home/mudrii/testenv/bin/activate.csh
```

any other workaround available?
