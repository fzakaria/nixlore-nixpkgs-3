From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gimp: bad interpreter
Date: Sat, 04 May 2019 18:43:09 +0000
Message-ID: <60937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60937
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I see the following warnings when running gimp:

```
$ gimp
GIMP-Warning: Bad interpreter referenced in interpreter file /nix/store/0hsy78qmsclkks0v9ykcmvx0wsllwyw8-gimp-with-plugins-2.10.10/lib/gimp/2.0/interpreters/pygimp.interp: python2

GIMP-Warning: Bad binary format string in interpreter file /nix/store/0hsy78qmsclkks0v9ykcmvx0wsllwyw8-gimp-with-plugins-2.10.10/lib/gimp/2.0/interpreters/pygimp.interp
```

Not sure if they are critical or not. I do have problems with one Python plugin, not sure if this could be related.

### Steps to reproduce

Run gimp from the terminal. I'm running it from i3+none desktop environment, if that matters.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.36, NixOS, 19.09.git.3d081ed (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60937
