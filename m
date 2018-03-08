From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cvs login on HighSierra gives Illegal instruction: 4
Date: Thu, 08 Mar 2018 15:56:52 +0000
Message-ID: <36532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36532
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Executing "cvs login" using nix-env on MacOS HighSierra gives the error "Illegal instruction: 4" while running cvs without the login parameter does correctly display the usage instructions. Any other commands like checkout also give the Illegal Instruction error.

### Steps to reproduce

```
$ nix-env -i cvs
installing ‘cvs-1.12.13’
these paths will be fetched (0.59 MiB download, 1.74 MiB unpacked):
  /nix/store/qygw1m2xnijiwc3aiav6513sgyii0yqw-cvs-1.12.13
fetching path ‘/nix/store/qygw1m2xnijiwc3aiav6513sgyii0yqw-cvs-1.12.13’...
...
created 571 symlinks in user environment
$ cvs login
Illegal instruction: 4
$
```

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.4.0, macOS 10.13.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(wchresta): `"nixpkgs-18.03pre129621.556e060d768"`
 - channels(root): `""`
 - nixpkgs: `/Users/wchresta/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36532
