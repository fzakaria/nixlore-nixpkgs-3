From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox-bin: 47.0.1 -> 48.0
Date: Tue, 02 Aug 2016 14:32:52 +0000
Message-ID: <17452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17452
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- GTK+3 widgets are now properly displayed.
- Roar for moar protection against harmful downloads! We've got your back
- Process separation (e10s) is enabled for some of you. Like it? Let us know and we'll roll it out to more.
- Add-ons that have not been verified and signed by Mozilla will not load
- GNU/Linux fans: Get better Canvas performance with speedy Skia support. Try saying that three times fast
- WebRTC embetterments:
  - Delay-agnostic AEC enabled
  - Full duplex for GNU/Linux enabled
  - ICE Restart & Update is supported
  - Cloning of MediaStream and MediaStreamTrack is now supported
- Searching for something already in your bookmarks or open tabs? We added super smart icons to let you know
- The media parser has been redeveloped using the Rust programming language
- WebExtensions support is now considered as stable
- Workers can now use the Web Crypto API

https://www.mozilla.org/en-US/firefox/48.0/releasenotes/
###### Things done
- [X] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17452
base-commit: 982be4d55a770eb597f49fb8f8f1ba61f3fd8dfb
