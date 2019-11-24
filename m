From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell with coq+compcert will not start
Date: Sun, 24 Nov 2019 21:56:14 +0000
Message-ID: <74083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74083
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Shell with `coq` and `compcert` will fail to start with a following message:
```
bash: COQPATH: unbound variable
```
This is an issue because `compcert` depends on `coq` so they would be always included to the shell started by nix-review. I noticed this issue while reviewing #73958.

I suspect this is caused by #72347.

**To Reproduce**
Steps to reproduce the behavior:
```
NIXPKGS_ALLOW_UNFREE=1 nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/814f9104d721dcbf267720d8964095626b45321b.tar.gz -p compcert -p coq
```
This does not reproduce on release-19.09

**Expected behavior**
Shell will start, shell prompt will appear.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

cc @Ericson2314  @thoughtpolice @jwiegley @vbgl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74083
