From: "dbueno" <dbueno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs.gitAndTools.gitFull git-2.5.1 broken on OS X 10.10.5 due to swig-3.0.6 not being supported
Date: Fri, 04 Sep 2015 19:27:31 +0000
Message-ID: <9663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9663
X-GitHub-Login: dbueno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Below is the result of my attempting to install it. (I have git minimal installed, that's why it is replacing old git.)

```
13:21 $ nix-env -i --show-trace git
warning: there are multiple derivations named ‘git-2.5.1’; using the first one
replacing old ‘git-2.5.1’
installing ‘git-2.5.1’
error: while evaluating the attribute ‘postInstall’ of the derivation ‘git-2.5.1’ at /nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/pkgs/applications/version-management/git-and-tools/git/default.nix:17:3:
while evaluating ‘updateName’ at /nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/lib/meta.nix:31:25, called from /nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/pkgs/top-level/all-packages.nix:12902:22:
while evaluating ‘override’ at /nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/lib/customisation.nix:60:22, called from /nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/pkgs/top-level/all-packages.nix:12902:45:
while evaluating ‘makeOverridable’ at /nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/lib/customisation.nix:54:24, called from /nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/lib/customisation.nix:60:31:
while evaluating anonymous function at /nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/pkgs/applications/version-management/subversion/default.nix:1:1, called from /nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/lib/customisation.nix:56:12:
while evaluating ‘callPackageWith’ at /nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/lib/customisation.nix:93:35, called from /nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/pkgs/top-level/all-packages.nix:5841:11:
while evaluating ‘makeOverridable’ at /nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/lib/customisation.nix:54:24, called from /nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/lib/customisation.nix:97:8:
while evaluating anonymous function at /nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/pkgs/development/tools/misc/swig/3.x.nix:1:1, called from /nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/lib/customisation.nix:56:12:
while evaluating ‘mkDerivation’ at /nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/pkgs/stdenv/generic/default.nix:91:5, called from /nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/pkgs/development/tools/misc/swig/3.x.nix:3:1:
while evaluating ‘licenseAllowed’ at /nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/pkgs/stdenv/generic/default.nix:124:24, called from /nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/pkgs/stdenv/generic/default.nix:136:14:
while evaluating ‘throwEvalHelp’ at /nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/pkgs/stdenv/generic/default.nix:110:39, called from /nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/pkgs/stdenv/generic/default.nix:132:11:
Package ‘swig-3.0.6’ in ‘/nix/store/pjqn27mgv4xbgkk5yhskv18iw6jkwdsa-nixpkgs-16.03pre68172.81e47bc/nixpkgs/pkgs/development/tools/misc/swig/3.x.nix:27’ is not supported on ‘x86_64-darwin’, refusing to evaluate.
For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.
For `nix-env` you can add
  { allowBroken = true; }
to ~/.nixpkgs/config.nix.
```

Using nix-env (Nix) 1.9. Just updated channels immediately before this. I don't know how to get the nix-channel git revision or nixpkgs version, otherwise I would. It would be helpful if CONTRIBUTING.md told me how.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9663
