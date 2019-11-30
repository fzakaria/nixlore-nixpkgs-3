From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc with musl target
Date: Sat, 30 Nov 2019 18:09:45 +0000
Message-ID: <71195.c560007059@nixpkgs.nixlore.dev>
In-Reply-To: <71195@nixpkgs.nixlore.dev>
References: <71195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71195#issuecomment-560007059
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next obstacle (when building `cargo` after `rustc` has built):

```
error: cannot produce proc-macro for `failure_derive v0.1.5` as the target `x86_64-unknown-linux-musl` does not support these crate types
```

Which is probably https://github.com/rust-lang/rust/issues/40174.
