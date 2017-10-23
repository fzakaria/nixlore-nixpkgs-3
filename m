From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-vm-tools: vmtoolsd uses wrong path to `shutdown`
Date: Mon, 23 Oct 2017 11:53:40 +0000
Message-ID: <30717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30717
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The VMWare guest service uses `open-vm-tools`, and when doing a guest restart, `vmtoolsd` will run the command `/sbin/shutdown`, which of course doesn't exist.

I believe the only way to fix this is to patch https://github.com/vmware/open-vm-tools/blob/e0a7b4e98bd6d6af06d31212dfdc82610d37e4d3/open-vm-tools/lib/system/systemLinux.c#L366 - it is the only call to `system()` I could find easily so I assume that's the only thing that needs fixing.

I think the easiest patch is to remove the `/sbin/` before `shutdown`, it will then get the correct `shutdown` from the system path.

/cc @joamaki

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30717
