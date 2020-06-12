From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_unreproducible_python3.7_binaries_refer_to_/build/pip-unpac?= =?utf-8?q?ked-wheel-=E2=80=8Bj79n=5F99h?=
Date: Fri, 12 Jun 2020 19:17:19 +0000
Message-ID: <81441.c643442637@nixpkgs.nixlore.dev>
In-Reply-To: <81441@nixpkgs.nixlore.dev>
References: <81441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81441#issuecomment-643442637
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We would also have to generate the bytecode again but in a reproducible way.

Something like this? :D
```
postFixup = ''
  for pycache in $(find $out -name __pycache__) ; do
    rm -fr ''${pycache}
  done
  python -m compileall $out
'';
```

This seems to be enough:
```
postFixup = ''
  python -m compileall -f $out
'';
```
