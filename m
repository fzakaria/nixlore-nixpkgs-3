From: "glasserc" <glasserc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildPythonPackage sets LANG unconditionally
Date: Tue, 19 Mar 2019 17:08:56 +0000
Message-ID: <57911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57911
X-GitHub-Login: glasserc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As of #55826, all invocations of `buildPythonPackage` on NixOS set the `LANG` environment variable to `C.UTF-8`. However:

- At present, this locale does not appear to exist on NixOS (unstable).
- When developing Python modules, it's natural to use `nix-shell`, which (because `buildPythonPackage` inherits this `LANG`) changes the locale from the developer's normal one.

I can think of some workarounds but I don't really have enough information to figure out which one is the best.

- What is the point of setting `LANG` in this way? The release notes at https://github.com/NixOS/nixpkgs/blob/59c5630f605255e7c514062993c29abe4c328a4b/nixos/doc/manual/release-notes/rl-1903.xml explain that setting it's done to enable Unicode support. Is this necessary for all Python packages or just the interpreter? Why is it sufficient for this to happen at build time and not at runtime too?
- Is there an alternative to using `buildPythonPackage` when developing something in Python? It seems like the answer is no, eventually all Python code goes through `buildPythonPackage`.
- Is it OK for `nix-shell` to alter the developer's `LANG`? I have been using `nix-shell` as almost a lightweight `virtualenv` so this is surprising behavior to me, but maybe my expectations are wrong and `nix-shell` is first and foremost meant to create build environments (cf. https://github.com/NixOS/nix/pull/545).

### Steps to reproduce

`nix-shell '<nixpkgs>' -A python37.pkgs.pytest --command locale` produces:
```
locale: Cannot set LC_CTYPE to default locale: No such file or directory
locale: Cannot set LC_MESSAGES to default locale: No such file or directory
locale: Cannot set LC_ALL to default locale: No such file or directory
LANG=C.UTF-8
LC_CTYPE="C.UTF-8"
LC_NUMERIC="C.UTF-8"
LC_TIME="C.UTF-8"
LC_COLLATE="C.UTF-8"
LC_MONETARY="C.UTF-8"
LC_MESSAGES="C.UTF-8"
LC_PAPER="C.UTF-8"
LC_NAME="C.UTF-8"
LC_ADDRESS="C.UTF-8"
LC_TELEPHONE="C.UTF-8"
LC_MEASUREMENT="C.UTF-8"
LC_IDENTIFICATION="C.UTF-8"
LC_ALL=
```
## Technical details

> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.105, NixOS, 19.03beta171721.e0e29a5996e (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(ethan): `""`
 - channels(root): `"nixos-19.03beta171721.e0e29a5996e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57911
