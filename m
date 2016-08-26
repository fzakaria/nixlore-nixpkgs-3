From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install of python3.5-jupyter-1.0.0 fails on mac
Date: Fri, 26 Aug 2016 10:52:16 +0000
Message-ID: <17902.c242699968@nixpkgs.nixlore.dev>
In-Reply-To: <17902@nixpkgs.nixlore.dev>
References: <17902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17902#issuecomment-242699968
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might have causes the issue with `dbus` in 5a501bd828b19e9cef4589b3b9dc2852401a2882.

Note that
```
$ nix-shell -p python pythonPackages.pygobject3 -I nixpkgs=. --run "python -c 'import gi'"
$ nix-shell -p python pythonPackages.pygobject  -I nixpkgs=. --run "python -c 'import gi'"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ImportError: No module named gi
```
