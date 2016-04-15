From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vtk: darwin compatibility
Date: Fri, 15 Apr 2016 22:10:50 +0000
Message-ID: <14749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14749
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  ## \- [ ] Linux

Along with PR #14705, this gets vtkWithQt4 working on darwin.

It is mostly a matter of supplying the necessary frameworks, and
plumbing the system's CoreFoundation framework into cmake.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14749
base-commit: 15b2709365eab965b70102bc860146bc3bf06dc5
