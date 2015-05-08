From: "charles-cooper" <charles-cooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix tools use ascii instead of unicode apostrophe
Date: Fri, 08 May 2015 15:36:20 +0000
Message-ID: <7763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7763
X-GitHub-Login: charles-cooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all,
Is it at all possible to refactor nix tools in general so that instead of outputting unicode stuff like
instantiated ‘entropy-0.3.6.tar.gz’ -> ‘/nix/store/r7nsxd6k5ig8z6748rl49yzsc74pi89a-entropy-0.3.6.tar.gz.drv’
(unicode `‘’`, i.e. `0x2018, 0x2019`)
to use ascii `'`, i.e. `0x27`
This would make it easier to write tools which parse the output, and also make it slightly easier to copy / paste terminal output :)
I can find the relevant code and patch it but I was wondering specifically if this will cause breaking changes in the toolchain

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7763
