From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Package hexd and pixd
Date: Sun, 12 Nov 2017 19:03:38 +0000
Message-ID: <31567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31567
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Packaging `hexd` and `pixd`, two closely related utilities I wrote.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - (shouldn't be applicable I believe)
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
  - (no other packages should be affected since I'm introducing two new ones, so this should be vacuously true, but feels cheeky to check this box)
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

`hexd` is a simple hexdump tool which colourises different ranges of bytes with different colours, which makes it easy to spot patterns in the data. It also provides some useful flags, such as the ability to only hexdump a specific range of a file (or of several files).

`pixd` is based on `hexd` but tweaked to use half-block characters and 24-bit colours, displaying each byte as a coloured half-block. Each of the 256 byte values gets assigned to a unique colour taken from a colour palette (which is overridable with an environment variable), again for purposes of showing the structure and repeating patterns. That said, in practice I find `hexd` to be a lot more useful for reverse-engineering purposes, personally.

I wrote pixd this spring, and although it was mostly an experiment in visualizing arbitrary binary data, a lot of people seemed to like it and it got packaged in some other assorted distros (mostly ones related to computer security, penetration testing and so on). I thought I might as well write my own nix derivations for them, and having written them I thought I might as well contribute them back as well. :)

That said, I've been using NixOS for a grand total of a week now, and these are the second and third nix derivations I've written, so it'd be great if they were thoroughly reviewed and I'd be happy for any suggestions of improvements/changes. (The first one I wrote was me packaging pangoterm, and although I'm intending to pull-request it too, it's not quite ready for that yet. Since `hexd` and `pixd` basically amount to `make && make install` I figured they're good newbie derivations for me too.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31567
base-commit: 327c351cb2857657115672f36d7642c68c8727cd
