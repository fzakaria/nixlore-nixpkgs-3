From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Basename of current directory goes into derivation
Date: Sun, 02 Apr 2017 21:20:22 +0000
Message-ID: <24575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24575
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I found that when I build two perfectly identical directory tries (e.g. 2 clones of the same repository, e.g. `myproject` and `myproject2`) with `nix-build`, they get different hashes *if the name of the parent directory is different*.

## Technical details

This is because the `basename` of the directory is used [in the default `unpackPhase` here](https://github.com/NixOS/nixpkgs/blame/6648b04381b8fefb704824f5db898813f22dafbb/pkgs/stdenv/generic/setup.sh#L490).

This creates all kinds of problems, such as build derivations on the Jenkins continuous integration (which creates random temporary directories for builds) being different from those I build on my own computer.

To me this seems wrong: Why should something _above_ my project go into the derivation hash?

If yes, what would be a good workaround for this (how can I enforce that my dir always has the same name, independent of the parent directory's name)?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24575
