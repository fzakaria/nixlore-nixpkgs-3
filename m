From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel-watcher 0.9.0 broken in macOS
Date: Tue, 19 Feb 2019 00:10:13 +0000
Message-ID: <55991.c464928361@nixpkgs.nixlore.dev>
In-Reply-To: <55991@nixpkgs.nixlore.dev>
References: <55991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55991#issuecomment-464928361
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried a sandboxed build to reproduce?

```
nix-build --option sandbox true --option extra-sandbox paths '/System/Library/Frameworks /System/Library/PrivateFrameworks /usr/lib'
```
