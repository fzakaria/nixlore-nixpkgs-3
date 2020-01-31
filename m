From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Fri, 31 Jan 2020 19:07:20 +0000
Message-ID: <78967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Edit: An updated and improved version of this is being continued in #172736

This adds `buildNixShellImage`, which can be used to create a Docker image with an environment to build a derivation, similar to a `nix-shell`, but much purer.
```nix
with import <nixpkgs> {};
dockerTools.buildNixShellImage {
  name = "hello";
  drv = hello;
}
```
```
$ nix-build hello.nix
these derivations will be built:
[...]
Finished.
/nix/store/2irs3yciz5pvi8r63bd0w16wnynx4l7b-docker-image-hello-env.tar.gz
$ docker load -i result
506c9779afde: Loading layer  10.24kB/10.24kB
[...]
96557dcba6be: Loading layer  10.24kB/10.24kB
Loaded image: hello-env:2irs3yciz5pvi8r63bd0w16wnynx4l7b
$ docker run -it hello-env:2irs3yciz5pvi8r63bd0w16wnynx4l7b
bash-4.4$ genericBuild
unpacking sources
unpacking source archive /nix/store/3x7dwzq014bblazs7kq20p9hyzz0qh8g-hello-2.10.tar.gz
[...]
patching script interpreter paths in /home/outputs/out
checking for references to /tmp/ in /home/outputs/out...
bash-4.4$ $out/bin/hello
Hello, world!
```
This PR was sponsored by [Niteo](https://niteo.co/) :sparkles:

Ping @grahamc @nlewo @danieldk

###### Things done

- [x] Made sure it can build `pkgs.hello`, `pkgs.openssl` and `pkgs.id3v2`
- [x] Wrote docs for how to use it
- [x] Built the docs successfully

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78967
base-commit: b8b14f24258b1c2c6e0ef3d0b6d1cb70000cfdc5
