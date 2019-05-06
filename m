From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimp: bad interpreter
Date: Mon, 06 May 2019 21:43:39 +0000
Message-ID: <60937.c489794496@nixpkgs.nixlore.dev>
In-Reply-To: <60937@nixpkgs.nixlore.dev>
References: <60937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60937#issuecomment-489794496
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see the warning too.

This is what the file looks like on Arch:

```
python=/usr/bin/python2
python2=/usr/bin/python2
/usr/bin/python=/usr/bin/python2
:Python:E::py::python2:
```

nothing special compared to ours:

```
python=/nix/store/mb307xgf3x2z6111fkrsqdvh3gf9bk19-python-2.7.16/bin/python2
python2=/nix/store/mb307xgf3x2z6111fkrsqdvh3gf9bk19-python-2.7.16/bin/python2
/usr/bin/python=/nix/store/mb307xgf3x2z6111fkrsqdvh3gf9bk19-python-2.7.16/bin/python2
:Python:E::py::python2:
```

The file exists and is executable

```ShellSession
$ file /nix/store/mb307xgf3x2z6111fkrsqdvh3gf9bk19-python-2.7.16/bin/python2
/nix/store/mb307xgf3x2z6111fkrsqdvh3gf9bk19-python-2.7.16/bin/python2: symbolic link to python2.7
$ file --dereference /nix/store/mb307xgf3x2z6111fkrsqdvh3gf9bk19-python-2.7.16/bin/python2
/nix/store/mb307xgf3x2z6111fkrsqdvh3gf9bk19-python-2.7.16/bin/python2: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/siks2gcfwx6qwh27m7c5r5lixcr621bd-glibc-2.27/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, not stripped
```

Not really sure what is wrong. Also the Python scripts seem to work, at least `resynthesizer2` does.
