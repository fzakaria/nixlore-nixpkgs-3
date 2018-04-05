From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: octave: abort when printing figure to pdf
Date: Thu, 05 Apr 2018 11:35:22 +0000
Message-ID: <38459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38459
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When saving a plot figure to pdf in Octave, the program panics and aborts

### Steps to reproduce
```
$ octave --no-gui
octave:1> t = linspace(0,1);
octave:2> x = power(abs(t), 1/3);
octave:3> plot(t,x);
octave:4> print -dpdf output.pdf
warning: print.m: epstool binary is not available.
Some output formats are not available.
warning: called from
    __print_parse_opts__ at line 385 column 9
    print at line 315 column 8
error: gl2ps_print: support for gl2ps was unavailable or disabled when Octave was built
terminate called after throwing an instance of 'octave::execution_exception'
panic: Aborted -- stopping myself...
attempting to save variables to 'octave-workspace'...
save to 'octave-workspace' complete
[1]    14326 abort      octave --no-gui
```
Reproducible with both `octave` and `octaveFull` from `nixos-unstable`. If the GUI is used, the program exits with signal 6.

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.78, NixOS, 17.09.2873.4c3c0e824aa (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2873.4c3c0e824aa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38459
