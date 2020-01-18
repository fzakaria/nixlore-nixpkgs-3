From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system.autoUpgrade causes high cpu and memory load
Date: Sat, 18 Jan 2020 10:15:09 +0000
Message-ID: <77971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77971
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When using `system.autoUpgrade.enable = true;`, NixOS gets upgraded automatically.
If some packages have to be compiled, this may cause a very high CPU load and use several GB of memory, and make the machine unusable until the upgrade is done. (here recently: several minutes of full CPU load on all CPUs and ~5GB of memory).

Would it be possible to (a) restrict the CPU-usage, e.g. via nice and/or less parallel build, so the machine is still usable, (b) reduce the memory usage somehow or (c) skip large builds from autoUpgrade and notice root?

**To Reproduce**
- Install packages with no current binary-cache, so that they have to be compiled locally.
- set `system.autoUpgrade.enable = true;`
- Wait for the next upgrade.

**Expected behavior**
Less resource usage / less impact of the upgrade-process on the current use of the machine.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77971
