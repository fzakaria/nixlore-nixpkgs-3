From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: factor: a standard working directory is set to be in /nix/store
Date: Fri, 07 Sep 2018 07:36:08 +0000
Message-ID: <46300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46300
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Standard use of factor (including following the second step in the tutorial) requires using working directories.  The default location of the first working directory a new user comes across is set by this package to be in /nix/store.

That means the working directory is read-only, of course, and so it can't be used for its intended purpose.

There are work-arounds, but they don't go well with standard practice (I think) or the tutorial (definitely).


### Steps to reproduce

Install the factor package.

Run the first two steps of the tutorial:

```
USE: tools.scaffold

"palindrome" scaffold-work
```

Error message:

```
Unix system call “mkdir” failed:

Read-only file system (30)

It was called with the following arguments:

"/nix/store/ny5pmkk5hghbs6gmd22j95zkx8nxw7vd-factor-lang-0.97/..."
511
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.68, NixOS, 19.03pre151837.ca2ba44cab4 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46300
