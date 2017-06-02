From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use fallback mechanism in GRUB to automatically recover unbootable system
Date: Fri, 02 Jun 2017 17:28:38 +0000
Message-ID: <26332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26332
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It would be nice if a machine broken configuration would automatically recover into an older generation.
I found that GRUB is supporting [fallback](https://www.gnu.org/software/grub/manual/legacy/Booting-fallback-systems.html) which could be used to achieve this.

The machine would try to boot and if the boot fails for some reason it grub would start the previous generation. Other boot loaders probably have similar functionality.

This is especially useful on machines where you don't have access during the boot. For example on AWS I was unable to rollback after a miss configuration because the system couldn't mount the rootfs. A fallback mechanism like would have saved me :wink:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26332
