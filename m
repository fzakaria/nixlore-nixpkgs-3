From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mesa_drivers: build with older LLVM 3.6
Date: Mon, 30 Nov 2015 22:20:24 +0000
Message-ID: <11367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11367
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3e96b763d2458537e994a23478f5ce4257930f31 makes LLVM 3.7 the default Nixpkgs-wide. Since this commit, I have been unable to start X using the `radeon` driver. There is no error message in the `dmesg` output or in `/var/log/X.0.log`; X simply doesn't open a display. This patch builds `mesa_drivers` with the older LLVM 3.6 instead, in which case X does work. It is not necessary to use the older LLVM for any other packages, so this should be a minimal rebuild.

@wkennington @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11367
base-commit: 9b6420f200360325344c2f78b79f8bd549230fb6
