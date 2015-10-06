From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use rump kernel fs-utils to build disk images instead of a VM
Date: Tue, 06 Oct 2015 15:46:58 +0000
Message-ID: <10257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10257
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/rumpkernel/fs-utils.

The problem with the VM approach is that it causes trouble for builders running in e.g., Amazon EC2, since we don't have nested virtualization, so the image-building VM is painfully slow. The slowness also applies on platforms like Darwin, where `qemu-kvm` is not a thing (no KVM) so we're forced to emulate.

`fs-utils` allows us to run filesystem operations purely in user space, which should be both cleaner and faster on EC2 and Darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10257
