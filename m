From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chirp: No module named gtk
Date: Sun, 24 Nov 2019 20:36:28 +0000
Message-ID: <74079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74079
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After building chirp from master or release-19.09 branch, chirpw does not start and throws
```
WARNING: python-future package is not available; chirp.drivers.tk8180 requires it
Traceback (most recent call last):
  File "/nix/store/9xis5b779bn696vhqs6za4a9r5rh69zr-chirp-daily-20190925/bin/.chirpw-wrapped", line 131, in <module>
    from chirp.ui import mainapp
  File "/nix/store/9xis5b779bn696vhqs6za4a9r5rh69zr-chirp-daily-20190925/share/chirp/chirp/ui/mainapp.py", line 26, in <module>
    import gtk
ImportError: No module named gtk
```
**To Reproduce**
Steps to reproduce the behavior:
1. Check out the master branch. I did git bisect and found out the following:
   - The lastest known working commit is 7d3b44c9be008a34a3f36a0303fd8d3f20191244
   - Then there are some commits where the build is broken
   - The first known commit where chirpw breaks is 0570a6b1268
2. build and execute chirpw with ``$ nix-shell -I nixpkgs=. -p chirp --run chirpw``
3. chirpw does not start and gives the error message above.

**Expected behavior**
I would expect that chirpw starts and shows me a gui.

**Additional context**
If this is fixed, this should be also backported to release-19.09. In master the package python27Packages.future may be also included as dependency for compatibility with additional radio devices.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 19.09.891.80b42e630b2 (Loris)
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.891.80b42e630b2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```
cc: @the-kenny

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74079
