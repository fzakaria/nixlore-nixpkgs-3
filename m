From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Revamp NixOS VM test machinery to use libvirt
Date: Mon, 18 Jan 2016 22:13:57 +0000
Message-ID: <12460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12460
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this, we should be able to run most "VM" tests on AWS EC2 and similar VM providers. Currently we rely on `qemu-kvm`, and thus can't without nested virtualization.

In particular, I'm looking for support of libvirt's LXC and Xen providers for our test framework, as well as qemu, obviously. Most of our tests could easily run inside containers, and others could work fine as paravirtual Xen guests.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12460
