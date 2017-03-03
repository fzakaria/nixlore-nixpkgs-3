From: "amosbird" <amosbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ycmd fails to work after install
Date: Fri, 03 Mar 2017 06:45:50 +0000
Message-ID: <23433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23433
X-GitHub-Login: amosbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
 ❯ which ycmd                                                                                                                                                                                                                   (2m 26s 295ms)
/home/amos/.nix-profile/bin/ycmd

 ❯ ycmd --help
Traceback (most recent call last):
  File "/home/amos/.nix-profile/bin/ycmd", line 29, in <module>
    from server_utils import SetUpPythonPath, CompatibleWithCurrentCore
  File "/nix/store/alkshk0d86xhdjj6zk8cp3zvciwmswk0-ycmd-2017-02-03/lib/ycmd/ycmd/server_utils.py", line 25, in <module>
    import io
  File "/nix/store/7z5xc3xlpzq6w694p9mnxdbdp0rsskvs-python-2.7.13/lib/python2.7/io.py", line 51, in <module>
    import _io
ImportError: /nix/store/7z5xc3xlpzq6w694p9mnxdbdp0rsskvs-python-2.7.13/lib/python2.7/lib-dynload/_io.so: undefined symbol: PyUnicodeUCS4_EncodeUTF32
```
### Steps to reproduce
nix-env -i ycmd

## Technical details

* System: Centos 6.8
* Nix version: (Nix) 1.11.7
* Nixpkgs version: "17.09pre102350.fa03b82"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23433
