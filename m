From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: generate more symlinks for '.so'-files
Date: Thu, 25 May 2017 10:34:03 +0000
Message-ID: <26086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26086
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Every now and then I play GOG/HumbleBundle games in a nix-env. This works astonishingly well in most cases, but every now and then there are some missing libraries. Even though I add the package to my `gog.nix` file, this doesn't always work as programs may link to `foo.so.x.y` - and but we only provide `foo.so.x.y.z` and `foo.so.x`

## Example

 I just bought `The Stanley Parable` on HumbleBundle:
```
# ./The\ Stanley\ Parable\ Setup
./The Stanley Parable Setup: error while loading shared libraries: libbz2.so.1.0: cannot open shared object file: No such file or directory
# ls /lib/libbz2.*
/lib/libbz2.la  /lib/libbz2.so  /lib/libbz2.so.1  /lib/libbz2.so.1.0.6
```

## Resolution

We should ensure within the default pre-install phase that every library file gets all the symlinks to the less explicit version.

So `libABC.so.x.y.z` would be linked to from `libABC.so.x.y`, `libABC.so.x` and `libABC.so` by default, for every package - no more manually adding '.so'-links for specific packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26086
