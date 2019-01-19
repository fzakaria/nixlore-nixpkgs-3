From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conda doesn't work ("relocation error: /usr/lib/libc.so")
Date: Sat, 19 Jan 2019 13:44:58 +0000
Message-ID: <48780.c455781492@nixpkgs.nixlore.dev>
In-Reply-To: <48780@nixpkgs.nixlore.dev>
References: <48780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48780#issuecomment-455781492
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dug a bit deeper together with @hedning 

It seems the conda fhs user env adds some some entries to `LD_LIBRARY_PATH`:

```
conda-shell-4.3.31-chrootenv:ole@lapole:~$ echo $LD_LIBRARY_PATH 
/run/opengl-driver/lib:/run/opengl-driver-32/lib:/usr/lib:/usr/lib32
```

Removing `/usr/lib:/usr/lib32` and everything seems to work :)

I don't understand why though... The libc symlink in /usr/lib/ resolves to the same file that `ldd` claims the conda python use after removing the `/usr/lib` entries in `LD_LIBRARY_PATH`... The linker resolved to the same file as well..

Can a symlink chain affect how linking works?

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.93, NixOS, 18.09.1922.97e0d53d669 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(ole): `""`
 - channels(root): `"nixos-18.09.1922.97e0d53d669, oldnixos-16.09.1943.25f4906da6, unstable-19.03pre166449.be445a9074f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
