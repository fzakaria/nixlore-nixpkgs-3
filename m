From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_Add_configurationLimit_to_systemd-boot_to_prevent_r?= =?utf-8?q?unning_out_of_disk=E2=80=A6?=
Date: Tue, 25 Jun 2019 10:00:08 +0000
Message-ID: <63766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63766
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports 224a6562a4880195afa5c184e755b8ecaba41536 with backwards compatible default.

I'd like to backport this as this is blocking me using stable, as my /boot runs out of disk space.

The tricky bit of python is:

```python
>>> list(range(0, 10))
[0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
>>> list(range(0, 10)[-0:])
[0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
>>> list(range(0, 10)[-9:])
[1, 2, 3, 4, 5, 6, 7, 8, 9]

```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63766
base-commit: 0c6161e00b66aea55e0c64687c8bfd813f835a77
