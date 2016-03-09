From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python selinux not in Python path
Date: Wed, 09 Mar 2016 15:10:37 +0000
Message-ID: <13787.c194337491@nixpkgs.nixlore.dev>
In-Reply-To: <13787@nixpkgs.nixlore.dev>
References: <13787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13787#issuecomment-194337491
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can import `selinux` just fine.
```
$ nix-shell -p python27Packages.python libselinux -I nixpkgs=https://nixos.org/releases/nixos/15.09/nixos-15.09.1119.f6d1666/nixexprs.tar.xz --run "python -c 'import selinux; print(selinux)'"
<module 'selinux' from '/nix/store/d8m1s1ldyijwz5wid3s96017vz5h0d2n-libselinux-2.4/lib/python2.7/site-packages/selinux/__init__.py'>
```
How did you install `libselinux` and `python`? You will have to use `nix-shell` to get this working. Just installing with `nix-env` or through `environment.systemPackages` won't work (read: is unsupported) with Python on Nix.
