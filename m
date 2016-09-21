From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OCaml Compiler Versions
Date: Wed, 21 Sep 2016 17:34:09 +0000
Message-ID: <18819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18819
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently have support for a huge number of OCaml compilers, from the truly ancient 3.0.8, up to 4.02.3.

An increasing number of OCaml packages are mandating 4.02 or higher to build - in the tree right now, 57 packages which either fail to build with OCaml < 4.02, need to use an older version of the package, or need to add configure switches/patches to disable features.

This problem is not going away, it's only getting worse - of the packages I've been adding to the tree for work, only one of them did not mandate OCaml >=4.02 to work.

To exacerbate the situation, OCaml is switching to a new macro system (`ppx`) which is only supported in 4.02 and up. In #18572 I've tried to keep support around for the `camlp4` stuff around, but this is mostly a stopgap measure.

We need to make a few decisions:
1. Do we want to change the default OCaml version?
2. Do we really want to keep all these versions around?
3. Do we want to support `camlp4` in the future?

Personally, I'd propose:
1. Bump default OCaml to 4.02
2. Keep a minimal set of compiler versions (hopefully just 4.02 + one other) in order to keep any applications (not libraries) which may depend on older OCaml working.
3. Similarly to legacy OCaml compiler support, I'd recommend keeping `camlp4` versions of libraries around only in cases where they are used by a binary.

Obviously I'm not the one to make the decision, but something needs to be done about this or it's only going to get more difficult to keep up with the OCaml ecosystem.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18819
