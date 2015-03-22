From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] a2jmidid: wrap python path for a2j_control, fixes #6916
Date: Sun, 22 Mar 2015 10:19:53 +0000
Message-ID: <6931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6931
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`a2j_control` fails because dbus is not in the python path. The exact error
message is:
```
Traceback (most recent call last):
  File ".nix-profile/bin/a2j_control", line 11, in <module>
    import dbus
  ImportError: No module named dbus
```
The fix is to add the python dbus module to the build inputs and wrap the
python path for `a2j_control`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6931
base-commit: 6a7875fe3969db2191bd93e0a170d340a4a065ab
