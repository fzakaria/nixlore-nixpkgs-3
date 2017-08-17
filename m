From: "washort" <washort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python36: lack of _uuid_generate_time breaks uuid.uuid1()
Date: Thu, 17 Aug 2017 17:45:59 +0000
Message-ID: <28349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28349
X-GitHub-Login: washort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://github.com/NixOS/nixpkgs/commit/0a7e705f629c8dee29b06bb4c0be867e15c45059 breaks `uuid.uuid1()`

### Steps to reproduce

`nix-shell -p python36 --run "python -c 'import uuid; print(uuid.uuid1())'" `
yields
```
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/gq5v7fk2fp1r632ywcicixkh09h8qigg-python3-3.6.2/lib/python3.6/uuid.py", line 516, in uuid1
    if _uuid_generate_time and node is clock_seq is None:
NameError: name '_uuid_generate_time' is not defined
```
Additionally, some Python libraries such as `freezegun` assume `_uuid_generate_time` is present.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28349
