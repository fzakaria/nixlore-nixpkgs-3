From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: 0.3.0 -> 0.3.2
Date: Mon, 07 May 2018 19:40:03 +0000
Message-ID: <40032.c387179278@nixpkgs.nixlore.dev>
In-Reply-To: <40032@nixpkgs.nixlore.dev>
References: <40032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40032#issuecomment-387179278
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I investigated this issue on an aarch64 host a bit. Here's what I found:

```
yrashk@scw-bc6ec2:~/dir-exists-aarch64$ cat src/main.rs 
use std::fs::create_dir;

fn main() {
   create_dir("hello").expect("1");
   create_dir("hello").expect("2");
}
yrashk@scw-bc6ec2:~/dir-exists-aarch64$ cargo run --release
   Compiling dir-exists-aarch64 v0.1.0 (file:///home/yrashk/dir-exists-aarch64)
    Finished release [optimized] target(s) in 2.35 secs
     Running `target/release/dir-exists-aarch64`
thread 'main' panicked at '1: Os { code: 17, kind: AlreadyExists, message: "File exists" }', libcore/result.rs:945:5
note: Run with `RUST_BACKTRACE=1` for a backtrace.
yrashk@scw-bc6ec2:~/dir-exists-aarch64$ cargo run 
    Finished dev [unoptimized + debuginfo] target(s) in 0.0 secs
     Running `target/debug/dir-exists-aarch64`
yrashk@scw-bc6ec2:~/dir-exists-aarch64$ 
```

Bottom line: the "directory exists" error happens in release mode, but doesn't happen in debug. At least this is how it looks like to me.
