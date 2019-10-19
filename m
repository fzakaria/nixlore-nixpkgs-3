From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: make-disk-image: support for non-kvm hosts
Date: Sat, 19 Oct 2019 13:51:03 +0000
Message-ID: <71387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71387
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`make-disk-image` does not support building via QEMU user-mode emulation.

**To Reproduce**

Be on a machine without kvm.

    $ git clone https://gist.github.com/tomfitzhenry/6de07053f4bf4091ec743e2614b94306 image-no-kvm
    $ cd image-no-kvm
    $ nix-build

**Expected behavior**

The disk image is built: https://gist.github.com/tomfitzhenry/6de07053f4bf4091ec743e2614b94306#file-expected-txt

I can produce the desired effect with this hack https://github.com/tomfitzhenry/nixpkgs/commit/f71f07f6277216fc4e992177c72734509f347dac but that isn't suitable for a PR. :)

**Actual behaviour**

The disk image fails to build: "a 'x86_64-linux' with features {kvm} is required"

https://gist.github.com/tomfitzhenry/6de07053f4bf4091ec743e2614b94306#file-actual-txt

**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.71-1.pvops.qubes.x86_64, Debian GNU/Linux, 10 (buster)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(user): `"nixpkgs-20.03pre197053.d08a7431561"`
 - nixpkgs: `/home/user/src/nixpkgs`

$ ( cd ~/src/nixpkgs; git rev-parse HEAD )
552e55ac2b91ab758a8f450ab87b22306e9c150e
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71387
