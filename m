From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow using LLVM for cross compilation toolchain
Date: Wed, 27 Feb 2019 23:04:49 +0000
Message-ID: <55750.c468066802@nixpkgs.nixlore.dev>
In-Reply-To: <55750@nixpkgs.nixlore.dev>
References: <55750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55750#issuecomment-468066802
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah just use the config:

```
nix-build -A hello --arg config '{ config = "x86_64-unknown-linux-musl"; useLLVM = true; }'
```
