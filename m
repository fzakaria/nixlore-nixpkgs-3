From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: setuptools namespaces are broken (give collisions)
Date: Sun, 22 Nov 2015 10:30:34 +0000
Message-ID: <2412.c158743684@nixpkgs.nixlore.dev>
In-Reply-To: <2412@nixpkgs.nixlore.dev>
References: <2412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2412#issuecomment-158743684
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is actually an upstream issue. If two packages that have namespaces are in different PYTHONPATH, it won't work.

See

```
>>> logilab.__path__
['/nix/store/qsbzp85rx4dglkk5dk70i2ly7fcapcw6-python2.7-logilab-constraint-0.6.0/lib/python2.7/site-packages/logilab']
```

vs. virtualenv

```
>>> logilab.__path__
['/home/ielectric/dev/test/lib/python2.7/site-packages/logilab']
```

which clearly works because both packages are in the same folder.
