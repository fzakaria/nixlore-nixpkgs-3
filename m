From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Sun, 15 Mar 2020 20:27:15 +0000
Message-ID: <82342.c599260181@nixpkgs.nixlore.dev>
In-Reply-To: <82342@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#issuecomment-599260181
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you note that this needs testing, I tried it on the recently-added `zoxide` package. (If it's useful to know: I run an "other Linux distribution", Arch, as opposed to NixOS.)

After building `cargo`, it proceeded to build the project, followed by tests. With this patch, they completed instantly (because there are none to run). I cannot comfortably speak for the Nix code, but the functionality works fine in this case.

```
running tests
Running cargo cargo test --release --target x86_64-unknown-linux-gnu --frozen --
   Compiling zoxide v0.2.1 (/build/source)
    Finished release [optimized] target(s) in 0.50s
     Running target/x86_64-unknown-linux-gnu/release/deps/zoxide-6631378e48db285a

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out
```

EDIT: If there's anything else I can help with, let me know -- excited to see this land to reduce unnecessary compilation.
