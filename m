From: "fmpwizard" <fmpwizard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] go: 1.12.7 -> 1.12.8, 1.11.12 -> 1.11.13
Date: Tue, 13 Aug 2019 23:26:53 +0000
Message-ID: <66595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66595
X-GitHub-Login: fmpwizard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Upstream update (this is a security update that affects http2)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @rvolosatovs

----------------------------------

First time contributing here so  a few notes, this is who I got the sha256, but note how the one I got for the 1.12.7 doesn't match what is on master right now:
```
$ nix-prefetch-url --unpack https://dl.google.com/go/go1.12.7.src.tar.gz
unpacking...
[21.0 MiB DL]
path is '/nix/store/mz292x2airgwp2mh0v9nmj0wavw7aj56-go1.12.7.src.tar.gz'
16zf3jxrji01rxn318hqmm6yhp5qjgg2k11ypadm1x2w7rdpr39j
$ nix-prefetch-url --unpack https://dl.google.com/go/go1.12.8.src.tar.gz
unpacking...
[21.0 MiB DL]
path is '/nix/store/ypyn3m33zbr60h9vqk9j5i6lzxprgn1k-go1.12.8.src.tar.gz'
1wamgb1kk379ys6v9vr60lnvrbnr2vvdshx2ahhpc86yzix2yl79
$ nix-prefetch-url --unpack https://dl.google.com/go/go1.11.13.src.tar.gz
unpacking...
[20.1 MiB DL]
path is '/nix/store/rf6wll3sajsl0xhzs2lm649vfmq2z54q-go1.11.13.src.tar.gz'
0vr95zb2rky42wfh1jd4fvbm9wcq1mnii0742pfx7j8h7kk83462

```
Then, I tried to follow [docs about submitting changes](https://nixos.org/nixpkgs/manual/#chap-submitting-changes), but this part:
```
nix-env -i pkg-name -f <path to your local nixpkgs folder>
```
gives me:
```
$ nix-env -i go -f pkgs/
warning: name collision in input Nix expressions, skipping '/home/diego/work/ascendant/nixpkgs/pkgs/applications/editors/vscode/generic.nix'
warning: name collision in input Nix expressions, skipping '/home/diego/work/ascendant/nixpkgs/pkgs/applications/editors/yi/wrapper.nix'
error: too many Nix expressions in directory '/home/diego/work/ascendant/nixpkgs/pkgs/applications/misc'

```
I also tried passing a closer path to the go compiler nix file:
```
$ nix-env -i go -f pkgs/development/compilers
warning: name collision in input Nix expressions, skipping '/home/diego/work/ascendant/nixpkgs/pkgs/development/compilers/gcc/5'
warning: name collision in input Nix expressions, skipping '/home/diego/work/ascendant/nixpkgs/pkgs/development/compilers/llvm/4'
warning: name collision in input Nix expressions, skipping '/home/diego/work/ascendant/nixpkgs/pkgs/development/compilers/llvm/5'
warning: name collision in input Nix expressions, skipping '/home/diego/work/ascendant/nixpkgs/pkgs/development/compilers/llvm/6'
warning: name collision in input Nix expressions, skipping '/home/diego/work/ascendant/nixpkgs/pkgs/development/compilers/llvm/7'
warning: name collision in input Nix expressions, skipping '/home/diego/work/ascendant/nixpkgs/pkgs/development/compilers/llvm/8'
warning: name collision in input Nix expressions, skipping '/home/diego/work/ascendant/nixpkgs/pkgs/development/compilers/mono/4.nix'
warning: name collision in input Nix expressions, skipping '/home/diego/work/ascendant/nixpkgs/pkgs/development/compilers/mono/5.nix'
warning: name collision in input Nix expressions, skipping '/home/diego/work/ascendant/nixpkgs/pkgs/development/compilers/mozart/binary.nix'
warning: name collision in input Nix expressions, skipping '/home/diego/work/ascendant/nixpkgs/pkgs/development/compilers/ocaml/generic.nix'
warning: name collision in input Nix expressions, skipping '/home/diego/work/ascendant/nixpkgs/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix'
error: cannot auto-call a function that has an argument without a default value ('stdenv')
```
If you can spell it out for me, I can run any testing I need to.

For reference, this update comes with some pretty big security fixes [https://groups.google.com/d/topic/golang-nuts/fCQWxqxP8aA/discussion](https://groups.google.com/d/topic/golang-nuts/fCQWxqxP8aA/discussion)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66595
base-commit: 893b50ab9d6bc345230a259a57fc1c7e959c2cc5
