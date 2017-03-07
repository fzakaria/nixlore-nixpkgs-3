From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox, firefox-bin: 51.0.1 -> 52.0, firefox-esr: 45.7esr -> 52.0esr
Date: Tue, 07 Mar 2017 14:22:30 +0000
Message-ID: <23599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23599
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Various security fixes (Security Advisories does not seem to be updated: https://www.mozilla.org/en-US/security/known-vulnerabilities/firefox/#firefox52)
- Added support for WebAssembly
- Implemented the Strict Secure Cookies specification
- Added user warnings for non-secure HTTP pages with logins.
- Enhanced Sync to allow users to send and open tabs from one device to another.
- Removed support for Netscape Plugin API (NPAPI) plugins other than Flash.
- Display (but allow users to override) an “Untrusted Connection” error when encountering SHA-1 certificates that chain up to a root certificate included in Mozilla’s CA Certificate Program.
- Improved experience for downloads
- Removed Battery Status API
- Enabled CSS Grid Layout
- Improved security for screen sharing
- Redesigned Responsive Design Mode

https://www.mozilla.org/en-US/firefox/52.0/releasenotes/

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
GitHub: https://github.com/NixOS/nixpkgs/pull/23599
base-commit: 1af3a9854f2353616873c330922c9879157f0bb5
