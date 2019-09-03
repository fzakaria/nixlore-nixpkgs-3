From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/81] Vacation PR: multi-paged, styled, searchable docs with wrapper tooling and epubs for NixOS and Nixpkgs
Date: Tue, 03 Sep 2019 17:41:47 +0000
Message-ID: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TLDR:

 - New nixpkgs manual: http://gsc.io/70266391-48a6-49be-ab5d-acb5d7f17e76-nixpkgs/doc/nixpkgs-manual/html/index.html
 - Nixpkgs manual, epub: http://gsc.io/70266391-48a6-49be-ab5d-acb5d7f17e76-nixpkgs/doc/nixpkgs-manual/nixpkgs-manual.epub
 - New NixOS manual: http://gsc.io/70266391-48a6-49be-ab5d-acb5d7f17e76-nixos/doc/nixos-manual/html/index.html
 - NixOS manual, epub: http://gsc.io/70266391-48a6-49be-ab5d-acb5d7f17e76-nixos/doc/nixos-manual/nixos-manual.epub

###### Motivation for this change

 - The generated doc pages are huge and don't get indexed. 
 - Ctrl-F is a decent search tool, but a proper search engine with stemming is better.
 - Smaller pages are easier to navigate.
 - The output of `nix-build ` was boring.

###### Things done

1. Introduce a `docbook-index` tool for indexing DocBook against the generated HTML.
2. Split up the outputted documentation in to many smaller pages.
3. Added a whole new layout and theme to the docs which is consistent across NixOS and Nixpkgs.
4. Added a local, in-browser search engine (Elasticlunr, what Rust uses.)
5. Way reduced the complexity of generating the Nixpkgs and NixOS docs.
6. Made the Nixpkgs and NixOS docs build the same way.
7. Created `nix-doc-tools`, a metapackage used for building our documentation.
8. Updated the `how to write docs for nixos` docs to account for the `nix-doc-tools` tooling updates. 

BTW: nixpkgs and nixos docs are built the same way, so the docs apply to both.

Major thanks to @samueldr for the work on this.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

NOT DONE:
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
Need to determine the impact of building these docs on the minimal ISO.

I'm going on vacation, so I'll be back on the 16th or so to see what y'all think.

_btw, samueldr can make fixes to this branch for style/js things :)_

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68020
base-commit: 6289e66805dfc0b30c01990fedaef78725a32909
