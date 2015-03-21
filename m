From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: a2j_control fails because dbus is not in the python path
Date: Sat, 21 Mar 2015 11:21:23 +0000
Message-ID: <6916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6916
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`a2j_control` is an executable of the a2jmidid project. The exact error message is
```
Traceback (most recent call last):
  File "/home/sven/.nix-profile/bin/a2j_control", line 11, in <module>
    import dbus
ImportError: No module named dbus
```
I suggest changing `stdenv.mkDerivation` to `buildPythonPackage` and add `pythonDBus` to the `pythonPath`. @cillianderoiste can you please comment on my suggestion?

Best,
Sven

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6916
