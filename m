From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perf can't find docs
Date: Fri, 03 Aug 2018 11:08:16 +0000
Message-ID: <44393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44393
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Perf report fails to run because it cannot find tips.txt
There's a similar bug in RedHat bugzilla (https://bugzilla.redhat.com/show_bug.cgi?id=1448402)

### Steps to reproduce
    >perf record ls
    ...
    >perf report perf.data
    <Cannot load tips.txt file, please install perf!>

## Technical details
    > nix-shell -p nix-info --run "nix-info -m"
     - system: `"x86_64-linux"`
     - host os: `Linux 4.14.59, NixOS, 18.03.133023.18401b99f3f (Impala)`
     - multi-user?: `yes`
     - sandbox: `no`
     - version: `nix-env (Nix) 2.0.4`
     - channels(void): `""`
     - channels(root): `"nixos-18.03.133023.18401b99f3f, nixpkgs-18.09pre144771.8e78a9a68fe"`
     - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44393
