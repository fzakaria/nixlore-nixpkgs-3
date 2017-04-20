From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Experimental (preview) Pharo packaging
Date: Thu, 20 Apr 2017 12:46:58 +0000
Message-ID: <25058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25058
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an experimental new packaging of [Pharo](http://pharo.org/) for nixpkgs. I am concerned that this may be a dead-end due to the [xkcd 927](https://xkcd.com/927/) problem. There are too many ways to distribute and install Pharo applications and I may simply be making that worse. However, I would not like this work to be lost and so I share it here now.

This branch provides a few packages:

- `pharo-vm` is a wrapper for starting a suitable virtual machine. These days there are at least three mutually incompatible variants of the VM and each application will work in exactly one of them. The wrapper hides this complexity from the user and chooses the right one automatically. (This is based on a script shared on an upstream pharo mailing list.)
- Several applications (images): `pharo-5.0`, `pharo-6.0`, `moose-6.1`, etc. These are binaries from the internet and provided for convenient & so that they are tested for compatibility with the VMs.
- Behind the scenes, three virtual machines. One (cog) is built from an old source release and the others (spur and spur64) are built from very recent code using different build options (32-bit vs 64-bit.)

Compared with the existing pharo support in nixpkgs this should be more compatible (updated VMs) and provides more images (additional to the "launcher" image that frankly does not seem to work that well or be very actively maintained.) This branch also features a rewritten virtual machine build derivation in `build-vm.nix` because the latest VMs have a different build procedure to the one that was packaged before.

Just now I am considering whether to drop branch entirely, or upstream the virtual machine part, or upstream the whole shebang. See [squeak vm-dev mailing list](http://lists.squeakfoundation.org/pipermail/vm-dev/2017-April/024854.html) post for the thought process.

Feedback on the overall direction from nixpkgs point of view would be welcome if anybody else is specifically interested in Pharo.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25058
base-commit: 6572f5e81b1cf5afef32929b888373a018052834
