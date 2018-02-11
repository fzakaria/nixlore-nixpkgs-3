From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: python35Packages.i3ipc
Date: Sun, 11 Feb 2018 20:27:30 +0000
Message-ID: <34828.c364785174@nixpkgs.nixlore.dev>
In-Reply-To: <34828@nixpkgs.nixlore.dev>
References: <34828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34828#issuecomment-364785174
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-shell -p python35.i3ipc --run "python3 -c 'import i3ipc'"
```

Python packages are part of the `pkgs` attribute of the interpreter, so `python35.pkgs.i3ipc` is the reference to the package. 

While it is now possible to use 
```
nix-shell -p python35.pkgs.i3ipc --run "python3 -c 'import i3ipc'"
```
the supported solution is
```
nix-shell -p 'python35.withPackages(ps: with ps; [ i3ipc ])' --run "python3 -c 'import i3ipc'"
```
The other one typically works, but not always because `python` is not always propagated and thus unavailable. Also, `withPackages` guarantees that you will have the Python that is "connected" to the package, and not accidentally the one that was in your `PATH`.

> It's my first week of nix (and I'm loving it).

Good to hear!
