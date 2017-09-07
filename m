From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Discussion] To better support polyglot packages, expose language-specific builders as bash functions
Date: Thu, 07 Sep 2017 17:43:58 +0000
Message-ID: <29086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29086
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

E.g., `buildRust` or `buildOcaml` would first be a bash function, and then our standard builders would be simple `mkDerivation` wrappers around that core logic. I want this because there are occasional polyglot packages that are a pain to package in Nix because you either start from scratch (from `stdenv.mkDerivation`) or you get a nicely factored language-specific builder.

Examples that come to mind:

- Go
- Ocaml
- Rust
- cmake is weird, but adding it as a buildInput gives you a hook that magically builds cmake stuff. Things get painful if you have cmake coexisting with something else or in a subdirectory.
- Haskell
- Python

Here are a couple of polyglot packages that could benefit from this:

- pants: a python build tool with a rust core. I currently pull in the rust core as a prebuilt artifact from the outside because it's painful to compile here, although I have some WIP work for doing the rust build in Nix
- xhyve (and docker-machine bindings to it): C, some OCaml, and possibly some Go if using docker

It would also be nice to start standardizing what it means to be a language-specific builder, but even if we don't, just having a basic expectation that there's a bash function to invoke (even if they all have slightly different interfaces) would make this sort of thing possible or even pleasant.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29086
