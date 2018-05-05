From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update default attributes to latest version available
Date: Sat, 05 May 2018 21:02:12 +0000
Message-ID: <40015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40015
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a tracking issue for old top-level attributes when the newest version is not being used. The usual policy is to make the generic attribute point to the latest version available & specify the older versions as arguments to ```callPackage``` where needed. There are legitimate exceptions but always good to try to get the latest software. Most of the exceptions have to do with `core' attributes like gcc or llvm where we need to be very careful when updating to avoid mass rebuilds & potential breakage.

- [x] ansible: 2.4 -> 2.5
- [ ] antlr: 2.7.7 -> 4.7
- [ ] buildkite-agent: 2 -> 3
- [ ] libwnck: 2 → 3
- [ ] python: 2 -> 3 (#18185)
- [ ] premake: 4 -> 5
- [ ] spidermonkey: 31 -> 52
- [ ] zabbix: 1.8 -> 3.4
- [x] nodejs: 6.14.1 -> 9.11.1 (#40264)
- [x] mono: 4.4 -> 5.8
- [x] v8: 5.4.232 -> 6.2.414.27 (#60348)
- [ ] libxmlxx: 2.40.1 -> 3.0.1
- [ ] entropy
- [x] enchant: 1.6.1 -> 2.2.3 (#60348)
- [ ] boost: 1.6.7 -> 1.7.0
- [ ] wxGTK: 2.8 -> 3.1
- [ ] llvm: 7 -> 8
- [ ] gcc: 8 -> 9
- [ ] postgres: 9.6 -> 11
- [ ] ocaml: -> 4.07
- [ ] openimageio: 1 → 2
- [ ] icu: 59 -> 63 (64?)
- [ ] opencv: 2.x -> 4.0.1

This is not a complete list. Additions are welcome!

I am looking into making a script to finding these using ```nix-env -qaP``` but it is still a work in progress. All of the above were generated manually.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40015
