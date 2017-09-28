From: "casey" <casey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: bytecode in /bin
Date: Thu, 28 Sep 2017 12:49:11 +0000
Message-ID: <29896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29896
X-GitHub-Login: casey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that a `__pycache__` symlink had made it into my `/run/current-system/sw/bin` directory. It points to `/nix/store/$HASH-python3-3.6.2-env/bin/__pycache__`. Here's a listing of the contents: https://gist.github.com/casey/cf97e5abcdf5fee3a0f50ec9b03d5b38

I think this is a new issue. Python 3.6.2 was released on 2017-07-17, so I'm gussing it has to do with that. These files are not directly executable, so it should probably be filtered out of `bin`

Is the right way to fix this just to remove the directory in `postInstall`? Like so:

```
rm -r $out/bin/__pycache__
```

Happy to open PR if that's correct.

Pinging some of the package maintainers:
@chaoflow @domenkozar 

System information:
```
NixOS version: 18.03.git.a75265924f (Impala)
nix-env version: nix-env (Nix) 1.11.15
nixpkgs version: 18.03.git.a75265924f
build-use-sandbox: true
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29896
