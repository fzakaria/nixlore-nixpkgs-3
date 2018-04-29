From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: awscli broken by botocore update
Date: Sun, 29 Apr 2018 13:35:06 +0000
Message-ID: <39676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39676
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`awscli` does not build after ca52152a9198ae42e894829f8f192d39ac173356 "boto{3,core}: {1.6.0,1.9.3} -> {1.7.9,1.10.9}" by @copumpkin

### Steps to reproduce
```
$ nix-build -A pkgs.awscli
<snip>
installing
/build/awscli-1.14.50/dist /build/awscli-1.14.50
Processing ./awscli-1.14.50-py2.py3-none-any.whl
Requirement already satisfied: s3transfer<0.2.0,>=0.1.12 in /nix/store/vpg261ygnxfbq59hnq0n17v7lv5sz81g-python2.7-s3transfer-0.1.13/lib/python2.7/site-packages (from awscli==1.14.50)
Requirement already satisfied: rsa<=3.5.0,>=3.1.2 in /nix/store/nx1v5inh7gz5k8sa3riljb8xcyhxrldj-python2.7-rsa-3.4.2/lib/python2.7/site-packages (from awscli==1.14.50)
Requirement already satisfied: PyYAML<=3.12,>=3.10 in /nix/store/xkxv5i54vjcfff9sjp70ciqfpq6xx7jc-python2.7-PyYAML-3.12/lib/python2.7/site-packages (from awscli==1.14.50)
Collecting botocore==1.9.3 (from awscli==1.14.50)
  Could not find a version that satisfies the requirement botocore==1.9.3 (from awscli==1.14.50) (from versions: )
No matching distribution found for botocore==1.9.3 (from awscli==1.14.50)
builder for '/nix/store/463xc7bhf6qvpkv3d22jccbkjv8i2fx5-awscli-1.14.50.drv' failed with exit code 1
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.33, NixOS, 18.09.git.bbd3324 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-16.03.1299.a8e0739"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39676
