From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build ISO from channel, only from git checkout
Date: Tue, 13 Oct 2015 04:14:32 +0000
Message-ID: <10367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10367
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's currently not possible to build an ISO when `<nixpkgs>` resolves to channel. In other words, while this works:
```
nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-minimal.nix
```
... this will not work:
```
$ nix-instantiate --find-file 'nixpkgs'
/nix/store/c0ivz81b5x0xfn2i9649y6r30l1im6l5-nixos-16.03pre68117.c839c98/nixos/nixpkgs

$ nix-build '<nixpkgs/nixos>' -A config.system.build.isoImage -I nixos-config=$(nix-instantiate --find-file nixpkgs)/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
...
building path(s) ‘/nix/store/zz0hzi5imrg4927v6f8mv281qs6v6pbq-nixos-16.03pre69762.e916273’
ln: failed to create symbolic link '/nix/store/zz0hzi5imrg4927v6f8mv281qs6v6pbq-nixos-16.03pre69762.e916273/nixos/nixpkgs/.': File exists
builder for ‘/nix/store/kzsscdcfzsj5nv01px01232wmfilnz8n-nixos-16.03pre69762.e916273.drv’ failed with exit code 1
```
The source of the failure: [`nixos/modules/installer/cd-dvd/channel.nix`](https://github.com/NixOS/nixpkgs/blob/e916273209560b302ab231606babf5ce1c481f08/nixos/modules/installer/cd-dvd/channel.nix#L20).

Evidently, when `<nixpkgs>` points at a channel, `$out/nixos/nixpkgs` already exists. I'm not entirely sure, but I think the fix might be as simple as making the `ln` invokation predicated on the absence of `$out/nixos/nixpkgs`:
``` bash
if [ ! -e $out/nixos/nixpkgs ]; then
  ln -s . $out/nixos/nixpkgs
fi
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10367
