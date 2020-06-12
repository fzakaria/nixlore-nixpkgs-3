From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_unreproducible_python3.7_binaries_refer_to_/build/pip-unpac?= =?utf-8?q?ked-wheel-=E2=80=8Bj79n=5F99h?=
Date: Fri, 12 Jun 2020 19:10:47 +0000
Message-ID: <81441.c643440047@nixpkgs.nixlore.dev>
In-Reply-To: <81441@nixpkgs.nixlore.dev>
References: <81441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81441#issuecomment-643440047
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this would be a long time before it would be fixed upstream.
Maybe we should just add something like this for `buildPythonPackage` for the time being?
```
# putting this in postCheck doesn't work 
postFixup = ''
  for pycache in $(find $out -name __pycache__) ; do
    rm -fr ''${pycache}
  done
'';
```
