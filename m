From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/install-grub: Don't run GrubFs(/nix/store) if copyKernels is true
Date: Tue, 23 Sep 2014 12:41:15 +0000
Message-ID: <4231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4231
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington This was the quickest solution to disable running `GrubFs` on `/nix/store` when `copyKernels` is true, but I haven't digged through the Perl script enough to say if it is a good or bad solution. Feel free suggesting something else or submit another PR.

Some context: `GrubFs` fails when `/nix/store` is on NFS or CIFS, but in those cases `copyKernels` will be true anyway, and we shouldn't need to find a grub device. So we can simply skip running it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4231
base-commit: 2498984aada9eb72c4762a884c35f3b00a997a51
