From: "assembledev" <assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yoke: init at 0.24.0
Date: Tue, 22 Dec 2026 16:13:06 +0000
Message-ID: <577127.r6463751953@nixpkgs.nixlore.dev>
In-Reply-To: <577127@nixpkgs.nixlore.dev>
References: <577127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577127#pullrequestreview-6463751953
X-GitHub-Login: assembledev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222161306.pPTgE0THMDCGDVwST79SJBvc0tDoNSiQUpgqC36uex4@z>

Changes requested.

Built on x86_64 linux. Package fails on upstream [wasm flight](https://github.com/yokecd/yoke/releases/download/latest/atc-installer.wasm.gz) because of incorrect version. The .patch `replaceVars` omits `v`.
```
./result/bin/yoke flightplan demo ./atc-installer.wasm.gz
minimum version required to run this flight is v0.14.0 but got 0.22.2
---
failed to evaluate flight: failed to instantiate module: module closed with exit_code(1)
```

Also, are all 6 binaries needed? I see [installers](https://github.com/yokecd/yoke/releases/tag/latest) are shipped as wasm, so why not just `cmd/yoke`?
