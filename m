From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox: different behavior compared to Ubuntu and Windows regarding CSS Object Model
Date: Tue, 10 Jul 2018 14:37:59 +0000
Message-ID: <43286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43286
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The page at http://databrary.github.io/databrary/hlint.html is a HTML report that has clickable filters on the sidebar. Those filters work on Firefox 61 on both Windows and Ubuntu 16.04, but they don't work for me on NixOS 17.09. For more details, see https://github.com/ndmitchell/hlint/issues/511.

### Steps to reproduce

1. Visit http://databrary.github.io/databrary/hlint.html
2. Click on one of the filters in the sidebar
3. Observe that the main content doesn't change
4. See this error in the console:
![image](https://user-images.githubusercontent.com/538538/42516897-91611f1c-842c-11e8-8320-65da723ecc06.png)
5. Try the same in Chromium: everything works.
6. See the reports in hlint#511 of success on different OSs

That error as text:

    SecurityError: The operation is insecure. hlint.html:21
      deleteRules http://databrary.github.io/databrary/hlint.html:21:9
      show        http://databrary.github.io/databrary/hlint.html:46:13
      <anonymous> javascript:show('hint4'):1:1

## Technical details

See https://github.com/ndmitchell/hlint/issues/511 for more details. I believe this error has to do with CSSOM and CORS, though any further wisdom is beyond me.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3263.9e1d8b74706 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3263.9e1d8b74706"`
 - channels(b): `"unstable-18.09pre145524.2a8a5533d18"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43286
