From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Mon, 12 Mar 2018 02:06:06 +0000
Message-ID: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for `libreoffice`, `maxima`, `texlive`, `imagemagick`, `zathura`, `evince`, `youtube-dl`

###### Motivation for this change

Some things in Nixpkgs are testable via NixOS test, which is good.

But NixOS tests are an integration test framework for an OS. So they need a system path with a lot of things, a long list of system services, require `/dev/kvm` access, boot a full NixOS instance which is not instant — especially in KVM, have significant overhead even afterwards and a lot of sources of non-determinism and hard-to-track state transitions.

Also, they currently only support keyboard input.

What I present is a sample of how simple minimally useful tests «nothing obvious is broken» can be.

Highlights:
- Cheap; if I need X I just run `xdummy`, if I don't — even better.
- Self-contained: if you see something working in a sandbox test without VMs, you can always reproduce it inside a proper combination of namespace jails, and probably you can just run it in a `nix-shell`.
- Mouse-compatible: the recently added `fmbt` has an acceptable interface for OCR-driven mouse-based GUI testing.
- Transparent: I run few enough processes that I don't need to put random sleeps to let things settle. I know what I am waiting for and I can poll its state directly.
- Can test application-level integration: see a test that checks that Zathura can open pdfLaTeX output.
- Meta.
- There are some brief comments about the intent and planned evolution of the code.

Not done — more examples:
- Any abstraction. Current version of abstraction is _still_ somewhat weird, should be replaced after we have more tests.
- Any support for a test suite as a coherent whole. Well, you can build the entire `default.nix`.
- Connecting packages (and especially libraries) and tests. Realistically, `maxima.nix` is not a test for Maxima — it is a test for SBCL. How this should be reflected? This is a large an complicated topic, and NixOS tests could be the first goal anyway.
- Non-default pre-processing for OCR: right now I use a huge DPI or zoom on a small screen geometry precisely to make sure that a character is not just an edge, as edge detection mangles single-pixel-wide characters too much to recognise.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] almost NixOS
- ~Tested via one or more NixOS test(s) if existing and applicable for the change~ Emphatically not applicable

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36842
base-commit: 0077c7651c572b237f243abc898d1e0a84971d0b
