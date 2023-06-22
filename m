From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC too big for Hydra (aarch64 ATM)
Date: Thu, 22 Jun 2023 16:11:02 +0000
Message-ID: <66277.c1602945447@nixpkgs.nixlore.dev>
In-Reply-To: <66277@nixpkgs.nixlore.dev>
References: <66277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66277#issuecomment-1602945447
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, as of 9.6.2 I see no appreciable difference in binary distribution sizes on x86-64 and AArch64:
```
$ ls -lh 
total 396M
-rw-r--r-- 1 ben users 198M May 22 22:31 ghc-9.6.2-aarch64-deb10-linux.tar.xz
-rw-r--r-- 1 ben users 199M May 22 22:42 ghc-9.6.2-x86_64-deb10-linux.tar.xz
$ tar -xf ghc-9.6.2-aarch64-deb10-linux.tar.xz
$ tar -xf ghc-9.6.2-x86_64-deb10-linux.tar.xz
$ du -shc ghc-9.6.2-aarch64-unknown-linux/ ghc-9.6.2-x86_64-unknown-linux/
2.5G    ghc-9.6.2-aarch64-unknown-linux/
2.6G    ghc-9.6.2-x86_64-unknown-linux/
5.0G    total
```
