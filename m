From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] firefox-bin: 52.0.2 -> 53.0, firefox-esr: 52.0.2esr -> 52.1.0esr [Critical security fixes]
Date: Wed, 19 Apr 2017 23:19:58 +0000
Message-ID: <25043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25043
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Critical security fixes
- Two new 'compact' themes available in Firefox, dark and light, based on the Firefox Developer Edition theme
- Lightweight themes are now applied in private browsing windows
- Reader Mode now displays estimated reading time for the page
- Updated the design of site permission requests to make them harder to miss and easier to understand
- New visual design for audio and video controls
- Ended Firefox Linux support for processors older than Pentium 4 and AMD Opteron
- Support for WebM video with alpha, which allows playing videos with transparent backgrounds

https://www.mozilla.org/en-US/firefox/53.0/releasenotes/
https://www.mozilla.org/en-US/firefox/52.1.0/releasenotes/
https://www.mozilla.org/en-US/security/advisories/mfsa2017-10/

Tested (playing a YouTube video) both `firefox-bin` and `firefox-esr`. `firefox-esr` may not work with old profiles made with older `firefox-bin`, but it works with a fresh profile.

I could not build `firefox` (source package) yet. It now requires Rust and Cargo, but adding `cargo` and `rustc` (or `rust`) to `nativeBuildInputs` does not work.
[edit] I edited a wrong file. Now `configure` succeeds and compiling. [/edit]
[edit] I got `/tmp/nix-build-firefox-unwrapped-53.0.drv-0/firefox-53.0/extensions/spellcheck/hunspell/glue/mozHunspell.cpp:203:34: error: 'class Hunspell' has no member named 'get_dict_encoding'`. Maybe hunspell need to be updated. [/edit]

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25043
base-commit: e662e035f9ed4d125c7534bc65e01fc73a0b0f62
