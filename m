From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkForce for the kernel package in grsecurity.enable is a bit awkward
Date: Wed, 26 Apr 2017 15:03:07 +0000
Message-ID: <25246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25246
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to create an Amazon EC2 image with `security.grsecurity.enable = true`. Unfortunately the default kernel it uses is incompatible with EC2 and doesn't boot (which is a pain to debug thanks to AWS not having a real console). Unfortunately, the design of the current `grsecurity` module uses `mkForce` on the `kernelPackages`, so even though we have an EC2-compatible grsecurity kernel in nixpkgs, I need to jump through a couple of hoops to use it easily.

What I'd do instead is give the `grsecurity` NixOS module a `linuxPackages-grsec` option (I'm bad at naming, so pick something not awful) that defaults to the one you currently use `mkForce` on, then use that in the module config. Then in the `amazon-image.nix` module (and other virtualized systems like it), we'd also set `security.grsecurity.linuxPackages` to the suitable kernel. That wouldn't have any effect unless someone used `security.grsecurity.enable = true`, but would make things work sensibly out of the box for most users.

Does that make sense? It seems like an easy fix but I wanted to run it by folks first.

cc @joachifm @jammerful

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25246
