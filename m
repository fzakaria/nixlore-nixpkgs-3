From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lesspipe: missing dependency on file
Date: Fri, 23 Mar 2018 18:25:10 +0000
Message-ID: <37709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37709
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On my system when using lesspipe I get a message complaining that ` file` is missing

```
/nix/store/cfrkqx4cjm6hj0szgh22q6yhrvglnljf-lesspipe-1.82/bin/lesspipe.sh: line 47: file: command not found
```

The original PR 15338 acknowledges that dependencies aren't handled. As lesspipe makes use of what you have installed on your system, it might be too much to pull in tools for all the possible supported file formats.

At least having `file` as a dependency seems to make sense though, as it is needed for running in each case.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.85, NixOS, 17.09.3129.1dcd022f01b (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0pre5889_c287d731`
 - channels(root): `"nixos-17.09, nixos-unstable"`
 - channels(user): `"nixos-17.09.3200.f4f3e19eac8, nixos-unstable-18.03pre130932.cc4677c36ee"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37709
