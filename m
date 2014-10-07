From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] proot: User-space implementation of chroot, mount --bind and binfmt_misc
Date: Tue, 07 Oct 2014 00:43:12 +0000
Message-ID: <4406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4406
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a tool `proot`, which is a very useful tool for installing and testing a linux distribution in user space (such as cluster setup). The following is an introduction to PRoot from http://proot.me : 

PRoot is a user-space implementation of chroot, mount --bind, and binfmt_misc. This means that users don't need any privileges or setup to do things like using an arbitrary directory as the new root filesystem, making files accessible somewhere else in the filesystem hierarchy, or executing programs built for another CPU architecture transparently through QEMU user-mode. Also, developers can use PRoot as a generic Linux process instrumentation engine thanks to its extension mechanism, see CARE for an example. Technically PRoot relies on ptrace, an unprivileged system-call available in every Linux kernel.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4406
base-commit: 4b072cfe08e3d6878ac5e6bdbbcdc37e8a70aec9
