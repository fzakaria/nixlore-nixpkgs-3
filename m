From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kernel: move XFS_FS to extra kernel config, add additional platform with USER_NS support
Date: Tue, 24 Sep 2013 08:39:28 +0000
Message-ID: <1006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1006
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With XFS_FS enabled USER_NS can't be enabled. We need user namespaces for example for chromium sandbox to work and for fully isolated linux containers.

I put XFS_FS to kernelExtraConfig until XFS_FS will not support user namespaces. I also added additional platform with enabled user namespaces.

If there is any nicer better way please let me know.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1006
base-commit: 30559eb62630583869e36ce9b4d868f1519194f4
