From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enhance the Agda builder
Date: Fri, 26 Apr 2019 14:45:35 +0000
Message-ID: <60271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60271
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my sins, I'm trying to integrate some Agda code into the testing part of a production system. I'd like to use the Agda builder from Nixpkgs, but it could do with a few enhancements. I thought I'd open an issue discussing those so I can see whether other people agree before I try to actually implement anything.

Things I would like:
- Support for library files.
    - The current builder passes all dependencies using `-i`, we could probably use `AGDA_DIR` or `--library-file` now for many libraries.
    - Would need to think of how to handle fallback for libraries that don't use library files yet.
- `agdaWithPackages`
    - Obviously we'd want to preserve the existing ability for emacs to pick things up, but I think might be easier with `AGDA_DIR` now.
- Easier configuration of build flags.
    - It's a bit annoying to try and override `buildFlags` at the moment.
- Some simple enable/disable options for generating html/latex literate Agda output, and for producing compiled outputs via one of the backends.

Mentioning some people who seem to be involved: @Fuuzetsu @siddharthist

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60271
