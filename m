From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unicode not displaying correctly in notmuch-bower-0.11
Date: Fri, 22 Nov 2019 02:53:27 +0000
Message-ID: <73896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73896
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

All non-ascii characters appear to display incorrectly.  It can most easily be seen when viewing a thread, since bower uses unicode arrows.  A build of the 0.11 tag from source using my system (Gentoo) libraries does not show this issue.

### Steps to reproduce

With an already configured notmuch-bower on nixpkgs, just open any thread with 2 or more messages.  It should be obvious at this point.

This reproduces with nixpkgs on Ubuntu 18 LTS and Gentoo

I have not tried to reproduce on NixOS yet.

## Technical details

The arrows in threading appear like this in a native build:

`└•`

And this with the nixpgs build:

`~T~T ~@`


Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-65-generic, Ubuntu, 18.04.3 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(jmiller): `"nixpkgs-20.03pre202021.08c3826eb90"`
 - nixpkgs: `/export/jmiller/home/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73896
