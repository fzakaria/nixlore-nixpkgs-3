From: "mbrock" <mbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Tue, 14 Nov 2017 14:48:36 +0000
Message-ID: <31150.c344281621@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-344281621
X-GitHub-Login: mbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very happy to see this taking shape! Thanks so much for your work.

I got `carnix` installed from the pull request and tried running it on github.com/paritytech/ethabi but it seems stuck at 100% CPU after this output:

```
igloo:~/src/ethabi$ carnix Cargo.lock --src ./. -o ethabi.nix
Prefetching aho-corasick-0.6.3
Prefetching backtrace-0.3.3
Prefetching backtrace-sys-0.1.16
Prefetching cc-1.0.1
Prefetching cfg-if-0.1.2
Prefetching dbghelp-sys-0.2.0
Prefetching docopt-0.8.1
Prefetching dtoa-0.4.2
Prefetching error-chain-0.11.0
Prefetching heck-0.2.1
Prefetching itoa-0.3.4
Prefetching kernel32-sys-0.2.2
Prefetching lazy_static-0.2.9
Prefetching libc-0.2.32
Prefetching memchr-1.0.1
Prefetching num-traits-0.1.40
Prefetching quote-0.3.15
Prefetching regex-0.2.2
Prefetching regex-syntax-0.4.1
Prefetching rustc-demangle-0.1.5
Prefetching rustc-hex-1.0.0
Prefetching serde-1.0.15
Prefetching serde_derive-1.0.15
Prefetching serde_derive_internals-0.16.0
Prefetching serde_json-1.0.4
Prefetching strsim-0.6.0
Prefetching syn-0.11.11
Prefetching synom-0.11.3
Prefetching thread_local-0.3.4
Prefetching tiny-keccak-1.3.1
Prefetching unicode-segmentation-1.2.0
Prefetching unicode-xid-0.0.4
Prefetching unreachable-1.0.0
Prefetching utf8-ranges-1.0.0
Prefetching void-1.0.2
Prefetching winapi-0.2.8
Prefetching winapi-build-0.1.1
```

By the way, this project needs a Cargo feature flag to build the CLI tool, are those flags supported?
