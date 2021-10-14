From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37.withPackages has broken venv module
Date: Thu, 14 Oct 2021 09:22:18 +0000
Message-ID: <88711.c943175972@nixpkgs.nixlore.dev>
In-Reply-To: <88711@nixpkgs.nixlore.dev>
References: <88711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88711#issuecomment-943175972
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered a similar issue when combining `python36` and `python38` in a nix-shell, but in my case there is no venv involved  at all:
```
$ cat err.nix
{
  pkgs ? import (builtins.fetchGit {
    url = "https://github.com/NixOS/nixpkgs/";
    ref = "nixos-unstable";
  }) {}
}:

pkgs.mkShell {
  buildInputs = with pkgs; [ python36 python38 ];
}
$ nix-shell --pure err.nix
$ python3.8 -I -c 'print("Hello!")'
Hello!
$ python3.6 -I -c 'print("Hello!")'
Failed to import the site module
Traceback (most recent call last):
  File "/nix/store/kanzv0wxiscx6ax5xx81bzlpiy2qxwxd-python3-3.6.14/lib/python3.6/site.py", line 553, in <module>
    main()
  File "/nix/store/kanzv0wxiscx6ax5xx81bzlpiy2qxwxd-python3-3.6.14/lib/python3.6/site.py", line 539, in main
    known_paths = addusersitepackages(known_paths)
  File "/nix/store/kanzv0wxiscx6ax5xx81bzlpiy2qxwxd-python3-3.6.14/lib/python3.6/site.py", line 282, in addusersitepackages
    user_site = getusersitepackages()
  File "/nix/store/kanzv0wxiscx6ax5xx81bzlpiy2qxwxd-python3-3.6.14/lib/python3.6/site.py", line 258, in getusersitepackages
    user_base = getuserbase() # this will also set USER_BASE
  File "/nix/store/kanzv0wxiscx6ax5xx81bzlpiy2qxwxd-python3-3.6.14/lib/python3.6/site.py", line 248, in getuserbase
    USER_BASE = get_config_var('userbase')
  File "/nix/store/kanzv0wxiscx6ax5xx81bzlpiy2qxwxd-python3-3.6.14/lib/python3.6/sysconfig.py", line 601, in get_config_var
    return get_config_vars().get(name)
  File "/nix/store/kanzv0wxiscx6ax5xx81bzlpiy2qxwxd-python3-3.6.14/lib/python3.6/sysconfig.py", line 550, in get_config_vars
    _init_posix(_CONFIG_VARS)
  File "/nix/store/kanzv0wxiscx6ax5xx81bzlpiy2qxwxd-python3-3.6.14/lib/python3.6/sysconfig.py", line 421, in _init_posix
    _temp = __import__(name, globals(), locals(), ['build_time_vars'], 0)
ModuleNotFoundError: No module named '_sysconfigdata__linux_x86_64-linux-gnu'
$ env -u _PYTHON_SYSCONFIGDATA_NAME python3.6 -I -c 'print("Hello!")'
Hello!
```
The workaround is the same as @KenMacD found above:
```
shellHook = ''
  unset _PYTHON_HOST_PLATFORM 
  unset _PYTHON_SYSCONFIGDATA_NAME 
'';
```
