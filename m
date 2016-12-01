From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox-esr: 45.5.0 -> 45.5.1
Date: Thu, 01 Dec 2016 17:03:46 +0000
Message-ID: <20841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20841
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Critical security fix

 https://www.mozilla.org/en-US/security/advisories/mfsa2016-92/

See also #20827
See also #20828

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

It works except mp2t video playing.

I can play MP4, WebM, and Ogg videos with ESR (e.g. http://techslides.com/sample-webm-ogg-and-mp4-video-files-for-html5), but I cannot play videos on Twitter (e.g. https://twitter.com/search?q=%23PS4share%20&src=typd), which seems to be mp2t videos. I can play those videos with firefox-bin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20841
base-commit: 9e4538112ac0b2579cb140abb7798becb3af100e
