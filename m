From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mupdf: update mujs due to CVEs
Date: Sat, 11 Feb 2017 14:17:12 +0000
Message-ID: <22665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22665
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

We update the JS runtime to the latest version in order to address:

CVE-2016-10132: Null pointer dereference in regexp because of a missing check after allocating memory allowing for DoS

CVE-2016-10133: Heap buffer overflow write in js_stackoverflow allowing for DoS or possible code execution

CVE-2016-10141: An integer overflow vulnerability triggered by a regular expression with nested repetition. A successful exploitation of this issue can lead to code execution or a denial of service (buffer overflow) condition


While mupdf launches and opens PDFs just fine, I haven't really tested PDFs with JS. I found some test files here: http://www.pdfscripting.com/public/Free-Sample-PDF-Files-with-scripts.cfm

But those all fail with javascript errors. At least they are failing with the same errors as the unpatched mupdf and are also broken in okular.

cc: @grahamc @joachifm @FRidh 

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22665
base-commit: 693195fc8cd2e6c4e41674c218044b2038afbbfc
