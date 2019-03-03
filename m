From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffado: port to qt5
Date: Sun, 03 Mar 2019 09:19:35 +0000
Message-ID: <56745.c469004065@nixpkgs.nixlore.dev>
In-Reply-To: <56745@nixpkgs.nixlore.dev>
References: <56745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56745#issuecomment-469004065
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, at least, the file is produced:
```ShellSession
$ file result/lib/python3.7/site-packages/dbus/mainloop/pyqt5.so 
result/lib/python3.7/site-packages/dbus/mainloop/pyqt5.so: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
```
but I cannot use it:
```
$ nix-shell -p python3 python3.pkgs.pyqt5 --run 'python3 -c "import dbus.mainloop.pyqt5"'
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'dbus.mainloop.pyqt5'
```
