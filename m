From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcomps: init at 0.1.8
Date: Tue, 05 Dec 2017 16:11:02 +0000
Message-ID: <32348.c349353246@nixpkgs.nixlore.dev>
In-Reply-To: <32348@nixpkgs.nixlore.dev>
References: <32348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32348#issuecomment-349353246
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I will open a PR upstream for the patch
- Currently I have the following issue:
```
$ nix-shell -p 'python3.withPackages(ps: with ps; [ libcomps ])' -I nixpkgs=. --run "python -c 'import libcomps'"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/j5dgh01vxx4jq4in1i7fc2c30hirbjml-python3-3.6.3-env/lib/python3.6/site-packages/libcomps/__init__.py", line 1, in <module>
    from ._libpycomps import *
ImportError: libz.so.1: cannot open shared object file: No such file or directory
```
