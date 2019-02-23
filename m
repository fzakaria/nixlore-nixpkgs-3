From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python: package set updates before branch-off
Date: Sat, 23 Feb 2019 12:17:26 +0000
Message-ID: <55757.c466643743@nixpkgs.nixlore.dev>
In-Reply-To: <55757@nixpkgs.nixlore.dev>
References: <55757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55757#issuecomment-466643743
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting
```
$ nix-shell -I nixpkgs=. -p "python3.withPackages (ps: with ps; [ pykerberos ])" --run "python -c 'import kerberos'"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ImportError: /nix/store/77n1k65iv1ihk8j3jbz78rzl477p3qlr-python3-3.7.2-env/lib/python3.7/site-packages/kerberos.cpython-37m-x86_64-linux-gnu.so: undefined symbol: gss_nt_service_name
```
Any idea what's happening?
cc @catern
