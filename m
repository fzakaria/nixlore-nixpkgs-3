From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-cloud-sdk: gsutil does not work
Date: Mon, 10 Feb 2020 18:34:05 +0000
Message-ID: <79754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79754
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
$ gsutil cp this gs://there
Traceback (most recent call last):
  File "/nix/store/w6sf268nsl8zbirfy8659wnrsbwiwjsq-google-cloud-sdk-268.0.0/google-cloud-sdk/platform/gsutil/gsutil", line 21, in <module>
    gsutil.RunMain()
  File "/nix/store/w6sf268nsl8zbirfy8659wnrsbwiwjsq-google-cloud-sdk-268.0.0/google-cloud-sdk/platform/gsutil/gsutil.py", line 123, in RunMain
    import gslib.__main__
  File "/nix/store/w6sf268nsl8zbirfy8659wnrsbwiwjsq-google-cloud-sdk-268.0.0/google-cloud-sdk/platform/gsutil/gslib/__main__.py", line 75, in <module>
    from gslib.command_runner import CommandRunner
  File "/nix/store/w6sf268nsl8zbirfy8659wnrsbwiwjsq-google-cloud-sdk-268.0.0/google-cloud-sdk/platform/gsutil/gslib/command_runner.py", line 64, in <module>
    from gslib.tests.util import HAS_NON_DEFAULT_GS_HOST
ImportError: No module named tests.util
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix run -f '<nixpkgs>' google-cloud-sdk -c gsutil --help`

**Expected behavior**

Works.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0, NixOS, 20.03pre202933.bbeed8b9e7e (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre212209.eee784a1bb6"`
 - channels(nagisa): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: google-cloud-sdk
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79754
