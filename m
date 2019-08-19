From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ease the use of `perf probe`
Date: Mon, 19 Aug 2019 14:12:59 +0000
Message-ID: <66924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66924
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to trace some variables in the kernel. I tried using perf on nixos but this was not straightforward
`strace -olog perf probe -L tcp_cong_avoid_ai`
fails with
```
Failed to find the path for the kernel: No such file or directory
  Error: Failed to show lines.
```
I started developing a patch to add vmlinux (present in ${kernel.dev}/vmlinux) to tools/perf/util/symbol.c but there is no stable path to that file.

I've then stumbled on https://www.mail-archive.com/nix-commits-bounces@lists.science.uu.nl/msg04507.html that puts vmlinux in a stable path but it doesn't explain how perf looks into that folder: @viric  do you have a custom patch in your repo ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66924
