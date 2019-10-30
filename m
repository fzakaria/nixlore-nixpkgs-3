From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py3status: add dbus-python dependency
Date: Wed, 30 Oct 2019 15:45:56 +0000
Message-ID: <72297.r309312587@nixpkgs.nixlore.dev>
In-Reply-To: <72297@nixpkgs.nixlore.dev>
References: <72297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72297#pullrequestreview-309312587
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
fixes import issue
```
[4 built, 8 copied (2.3 MiB), 0.9 MiB DL]
https://github.com/NixOS/nixpkgs/pull/72297
3 package were build:
python27Packages.py3status python37Packages.py3status python38Packages.py3status
```
```
[nix-shell:/home/jon/.cache/nix-review/pr-72297]$ nix path-info -Sh ./results/python37Packages.py3status
/nix/store/3z4cgif8z1j1hqhiq10i95sf1spd35f7-python3.7-py3status-3.21     635.2M
[08:43:50] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix path-info -Sh ./result
/nix/store/yknd6wq5vbls0cpyp7fmw6g71lyaaivk-python3.7-py3status-3.21     630.0M
```
master:
```
[nix-shell:/home/jon/projects/nixpkgs]$ python
Python 3.7.4 (default, Jul  8 2019, 18:31:06)
[GCC 8.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import py3status.modules.spotify
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/p4afrmyw7g0cz97m7dx173q78j13fj0m-python3.7-py3status-3.20/lib/python3.7/site-packages/py3status/modules/spotify.py", line 58, in <module>
    import dbus
ModuleNotFoundError: No module named 'dbus'
>>>
```
PR:
```
[nix-shell:/home/jon/.cache/nix-review/pr-72297]$ nix-shell --pure -p "with import ./nixpkgs {}; python3Packages.py3status"

[nix-shell:/home/jon/.cache/nix-review/pr-72297]$ python
Python 3.7.5 (default, Oct 14 2019, 23:08:55)
[GCC 8.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import py3status.modules.spotify
>>>
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
