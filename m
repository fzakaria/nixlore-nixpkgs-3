From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling OpenSSL 1.1 is broken on most platforms
Date: Tue, 16 Feb 2021 09:50:38 +0000
Message-ID: <82924.c779718183@nixpkgs.nixlore.dev>
In-Reply-To: <82924@nixpkgs.nixlore.dev>
References: <82924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82924#issuecomment-779718183
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this today.

```ShellSession
$ nix build .#pkgsCross.raspberryPi.spasm-ng
```

fails on macOS due to the perl dependency of openssl failing to cross-compile. Specifically, the patchPhase failed to apply patches.
