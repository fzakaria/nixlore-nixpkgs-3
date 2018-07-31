From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keras broken with commit aaf4d12
Date: Tue, 31 Jul 2018 20:21:48 +0000
Message-ID: <44274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44274
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

@FRidh seem the Keras preprocessing routines were split off into their own package in 2.0.

The Nix version was then updated to 2.0 in commit aaf4d125ef55b596595ba7ff9ac6a07afd453e94 without verifying that it worked.  This broke the package as it is now necessary to also package the new `keras-preprocessing` package and provide it as a dependency to `keras`

### Steps to reproduce

```
...
Processing ./Keras-2.2.0-py2-none-any.whl
Requirement already satisfied: pyyaml in /nix/store/8lac5rzgwn3kp1vijmpykl6gc56fic2d-python2.7-PyYAML-3.13/lib/python2.7/site-packages (from Keras==2.2.0) (3.13)
Collecting keras-preprocessing==1.0.1 (from Keras==2.2.0)
  Could not find a version that satisfies the requirement keras-preprocessing==1.0.1 (from Keras==2.2.0) (from versions: )
No matching distribution found for keras-preprocessing==1.0.1 (from Keras==2.2.0)
builder for '/nix/store/s0cb3f99xvkbwlkjwscp9rbwbxajnx47-python2.7-Keras-2.2.0.drv' failed with exit code 1
```

https://hydra.nixos.org/build/78808924

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44274
