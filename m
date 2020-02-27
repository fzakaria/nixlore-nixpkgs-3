From: "ivantomac" <ivantomac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blender 2.82 with numpy does not find numpy at run-time
Date: Thu, 27 Feb 2020 23:18:30 +0000
Message-ID: <81218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81218
X-GitHub-Login: ivantomac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
blender 2.82 built with enableNumpy set to true builds and installs without errors, but at run-time it fails to find numpy.
There may be other issues with other libraries not being found as I'm having trouble activating a number of plugins and I don't think all use numpy, though at the moment I can only say for certainty numpy doesn't work.

**To Reproduce**
Steps to reproduce the behavior:

1. Install blender with `blender.override { enableNumpy = true; }`
2. Run blender and go to the Scripting tab.
3. Type `import numpy` in the console.

The following comes up:
```
>>> import numpy
Traceback (most recent call last):
  File "<blender_console>", line 1, in <module>
ModuleNotFoundError: No module named 'numpy'
```
This worked with 2.81.

**Expected behavior**
numpy should be imported with no errors.

**Metadata**
Result of `nix-shell -p nix-info --run "nix-info -m"`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.6, NixOS, 20.09pre214772.55beed9922c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre214772.55beed9922c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- blender
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81218
