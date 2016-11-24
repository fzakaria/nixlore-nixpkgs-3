From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R has a large number of superfluous dependencies.
Date: Thu, 24 Nov 2016 20:46:07 +0000
Message-ID: <20695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20695
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The R derivation enables almost every optional interpreter feature. At the very least I would expect to be able to configure whether or not the resulting interpreter supports:

- X11
- Cairo
- tcl/tk
- TeX
- graphviz

Not only are all of those dependencies pulled in, in order to build an interpreter without them one must write their own derivation. Ideally the R derivation would make these features optional, and I would expect them to be switched off by default.

What's the most idiomatic way to go about doing this? Would adding derivation arguments that simply switch these features on and off be sufficient?


### Steps to reproduce
- Build the R derivation on a headless system.
- Notice that X11 is being pulled in.
- Frown.


## Technical details

nixpkgs: "17.03pre96125.a6f392a"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20695
