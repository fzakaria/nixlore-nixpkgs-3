From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcWithPackages doesn't support GHC 6.10.4
Date: Mon, 04 Aug 2014 10:00:50 +0000
Message-ID: <3455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3455
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not possible to use `ghcWithPackages` to generate a GHC 6.10.4 environment because the old  `ghc-pkg` binary doesn't know about the `recache` action. I tried patching the script so that it just won't call that command, but that didn't help, because apparently GHC 6.10.4 doesn't have the ability to read a `package.conf.d` directory either.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3455
