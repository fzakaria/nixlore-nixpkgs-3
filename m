From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Replace in-tree AppArmor kernel patches
Date: Wed, 18 Mar 2015 11:40:24 +0000
Message-ID: <6872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6872
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch removes the in-tree AppArmor kernel patches for linux 3.2
and 3.4, instead using patches from the apparmor-kernel-patches package.

I have confirmed that the checksums are in fact the same, and
I am able to do `map (x: readFile x.patch) linux_3_{2,4}.kernelPatches`
and have the patch contents read back to me, which indicates to me that
the builds should work as before.

A possible refinement is to provide a convenience wrapper for accessing
AppArmor kernel patches (in `{ name = ...; patch = ...; }` format), but that
is beyond the scope of what I wanted to do here.

cc @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6872
base-commit: dda963caf1ec2bb91b04f1c46ce1d5f8a8b477f4
