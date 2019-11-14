From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mitigating the JCC Intel erratum
Date: Thu, 14 Nov 2019 18:07:01 +0000
Message-ID: <73412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73412
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
See https://www.phoronix.com/scan.php?page=news_item&px=GNU-Assembler-Patches-JCC and https://www.extremetech.com/computing/301876-one-of-intels-recent-bug-fixes-carries-a-performance-penalty for details.

Intel processors (Skylake through Cascade Lake) have a microcode bug affecting their conditional jump instructions, which occasionally causes hangs. The microcode mitigation fixes the immediate problem, but at a significant performance cost.

A software fix requires setting `-mbranches-within-32B-boundaries` on gas/gcc calls. This will be available in binutils 2.34, and we should use it.

However... this works by injecting NOPs into the resulting assembly, preventing it from containing any conditional jump instructions that straddle a 32-byte boundary. In other words, this will also reduce performance on processors that aren't affected, such all of AMD's.

This isn't remotely the first such bug, and it won't be the last.

I would propose that the impact is benchmarked, and if severe, that the x64 architecture is split into x64-amd and x64-intel such that they can be compiled with different compiler settings where appropriate. While the impact is _generally_ low, it can be much higher on some workloads.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73412
