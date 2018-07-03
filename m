From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.26.2 -> 1.27.0
Date: Tue, 03 Jul 2018 11:15:33 +0000
Message-ID: <42348.c402115598@nixpkgs.nixlore.dev>
In-Reply-To: <42348@nixpkgs.nixlore.dev>
References: <42348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42348#issuecomment-402115598
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test is failing because it's trying to run the stage-0 bootstrap compiler from a path that doesn't exist:
```
pid 22373] execve("/tmp/nix-build-rustc-1.27.0.drv-0/rustc-1.27.0-src/build/x86_64-unknown-linux-gnu/stage0/bin/rustc", ["/tmp/nix-build-rustc-1.27.0.drv-0/rustc-1.27.0-src/build/x86_64-unknown-linux-gnu/stage0/bin/rustc", "--version", "--verbose"], 0x7ffce28b5dc8 /* 186 vars */) = -1 ENOENT (No such file or directory)
```

`build/x86_64-unknown-linux-gnu/stage0/bin/rustc` does not exist. However, `./build/x86_64-unknown-linux-gnu/stage0-rustc/x86_64-unknown-linux-gnu/release/rustc` does exist.
