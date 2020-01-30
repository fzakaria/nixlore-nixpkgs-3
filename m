From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: singularity-tools.buildImage: FATAL: shell /bin/sh doesn't exist in container
Date: Thu, 30 Jan 2020 06:03:17 +0000
Message-ID: <78811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78811
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`singularity-tools.buildImage` does not appear to build valid singularity images. From https://github.com/NixOS/nixpkgs/issues/78743#issuecomment-579971706 it sounds like the container has `bash`, but it appears that singularity (now) requires `sh` instead

**To Reproduce**
1. create [default.nix](https://gist.github.com/jbedo/c32f6bb93470dc849e4d723c5cda7118):
```nix
{pkgs ? import <nixpkgs> {} }:
with pkgs;
singularity-tools.buildImage {
  name = "test";
  contents = [ hello ];
  runScript = "${hello}/bin/hello";
}
```
2. `nix-build`
3. As tested on NixOS (singularity 3.2.1):
```
> singularity run /nix/store/d57saxy6vhvnjjc4v6rqp9p7f6mwl6rp-singularity-image-test.img
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
FATAL:   exec /.singularity.d/actions/run failed: no such file or directory
> singularity shell /nix/store/d57saxy6vhvnjjc4v6rqp9p7f6mwl6rp-singularity-image-test.img
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
FATAL:   exec /.singularity.d/actions/shell failed: no such file or directory
```
4. As tested on [Sherlock](https://www.sherlock.stanford.edu/) (singularity 3.5.2-1.1.el7):
```
> singularity run ~/images/d57saxy6vhvnjjc4v6rqp9p7f6mwl6rp-singularity-image-test.img
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
FATAL:   shell /bin/sh doesn't exist in container
```
5. As tested on Ubuntu (singularity 2.5.2-dist)
```
> singularity run d57saxy6vhvnjjc4v6rqp9p7f6mwl6rp-singularity-image-test.img 
ERROR  : Unknown image format/type: d57saxy6vhvnjjc4v6rqp9p7f6mwl6rp-singularity-image-test.img
ABORT  : Retval = 255
```
I presume this failure on version <3 is expected.

Maintainer information:

@jbedo
(appreciate the help!!)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78811
