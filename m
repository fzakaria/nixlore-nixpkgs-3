From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: First-class Nix knowledge of reproducible builds
Date: Tue, 08 Sep 2015 21:03:19 +0000
Message-ID: <9731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9731
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian is putting [a lot of effort into getting full reproducibility](https://wiki.debian.org/ReproducibleBuilds), and I'm hoping we might be able to piggyback off of it. Has there been any effort to carry any of those patches over?

We also have the underused `nix-build --check` tool which would be nice to run during CI, at least on things that we declare to be reproducible.

One nice feature we could have is to add an attribute on a derivation called `meta.reproducible`. This would instruct Hydra (or some kind of build helper tool) to try running `nix-build --check` on it, because the package maintainer believes it should be reproducible. A builder would raise an error if it turned out not to be byte-for-byte identical, and we could have some sort of "verify trust" on supposedly reproducible builds that with probability `p` tries rebuilding substitutes from upstream and makes lots of noise if things don't match up.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9731
