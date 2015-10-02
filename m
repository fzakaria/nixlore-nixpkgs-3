From: "aespinosa" <aespinosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ruby, bundix: bundlerEnv-based packages installs Gemfiles in ~/.nix-profile
Date: Fri, 02 Oct 2015 06:07:06 +0000
Message-ID: <10177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10177
X-GitHub-Login: aespinosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I noticed when installing bundlerEnv packages that symlinks are also generated for Gemfile and Gemfile.lock files in ~/.nix-profile. This is harmless if you only installed a single ruby-based package. But then conflicts will happen after the second package is made.

```
nix-env -i bundix -i sup
Installing ‘bundix’
installing ‘sup-0.20.0’
building path(s) ‘/nix/store/hxwri0hrl64fy07bv0f12ii9rwxhz32d-user-environment’
Wide character in die at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 79.
collision between ‘/nix/store/9ww27zrsxbqrh66vhf76ahbkpsqnrpvn-bundix-bundle/Gemfile’ and ‘/nix/store/4vax7fw9rflsgzjlnanbbn9286sn2pnn-sup-0.20.0-bundle/Gemfile’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
builder for ‘/nix/store/0iv85dkvgvannw5a8k2b14lcg03pwj2m-user-environment.drv’ failed with exit code 255
error: build of ‘/nix/store/0iv85dkvgvannw5a8k2b14lcg03pwj2m-user-environment.drv’ failed
```

cc @cstrahan

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10177
