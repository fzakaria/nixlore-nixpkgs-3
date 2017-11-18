From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Init Centos 7.3 vmTools diskImage
Date: Sat, 18 Nov 2017 21:34:10 +0000
Message-ID: <31801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31801
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I'm looking to start building Nix RPMs for CentOS.  I've been studying the work of @abbradar [here](https://github.com/NixOS/nix/pull/1141) and, in an effort to learn more about the qemu build tools Nix provides and their interaction with RPM builds I packaged this up and tested it.
```
nix-repl> :b pkgs.vmTools.runInLinuxImage (pkgs.runCommand "echo-release" { diskImage = pkgs.vmTools.diskImages.centos73x86_64; } "cat /etc/redhat-release ")

building '/nix/store/i4l9ff2df2xlkcg2mppvap4myzwf485j-echo-release.drv'...
Formatting '/tmp/nix-build-echo-release.drv-0/disk-image.qcow2', fmt=qcow2 size=4294967296 backing_file=/nix/store/pqlkwpjq9ib7mm4zm5vym0pak8cngrnh-centos-7.3-x86_64/disk-image.qcow2 cluster_s
<snip>
CentOS Linux release 7.3.1611 (Core)
[    0.656767] reboot: Power down
```
And testing with a patchelf build (after modifying its `release.nix` to have this attribute):
```
$ nix-build -I nixpkgs=/home/bhipple/src/nixpkgs release.nix -A rpm_centos73x86_64
$ tree result/rpms
result/rpms
└── centos-7.3-x86_64
    ├── patchelf-0.10pre1234_abcdef-1.src.rpm
    ├── patchelf-0.10pre1234_abcdef-1.x86_64.rpm
    └── patchelf-debuginfo-0.10pre1234_abcdef-1.x86_64.rpm
```
If there's anything else I should test let me know!

Not related to this PR, but ideally I'd also like to add CentOS 7.4, but it appears that the upstream project keeps the latest release at http://mirror.centos.org and doesn't archive them into the permanent vault location until the following release comes out, so if I put a link to 7.4 it'll eventually end up [like this](http://mirror.centos.org/centos-7/7.3.1611/readme).  Perhaps someone who knows more about the CentOS release schedule can enlighten me?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31801
base-commit: b3de3893d0ccaa8ed6fbb597d7e5d018783c3e70
